import SceneKit
import UIKit

/// Soft HT SoftBandStandBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBandStandBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKNFBlooms(on: root)
        addKNFStems(on: root)
        addKNFLeaves(on: root)
        addKNFBees(on: root)
        addKNFDew(on: root)
        addKNFGrass(on: root)
        addKNFButterfly(on: root)
        addKNFStone(on: root)
        addKNFSoil(on: root)
        addKNFCloth(on: root)
        addKNFBase(on: root)
        addKNFShadow(on: root)
        polishSoftBandStandBarnMossCrestMaterials(on: root)
    }

    private static func addKNFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKNFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNFBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBandStandBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKNFStems(on root: SCNNode) {
        if root.childNode(withName: "htKNFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNFStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBandStandBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKNFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKNFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNFLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBandStandBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKNFBees(on root: SCNNode) {
        if root.childNode(withName: "htKNFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNFBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBandStandBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKNFDew(on root: SCNNode) {
        if root.childNode(withName: "htKNFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNFDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBandStandBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKNFGrass(on root: SCNNode) {
        if root.childNode(withName: "htKNFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNFGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBandStandBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKNFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKNFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNFButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBandStandBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKNFStone(on root: SCNNode) {
        if root.childNode(withName: "htKNFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNFStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBandStandBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKNFSoil(on root: SCNNode) {
        if root.childNode(withName: "htKNFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNFSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBandStandBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKNFCloth(on root: SCNNode) {
        if root.childNode(withName: "htKNFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNFCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBandStandBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKNFBase(on root: SCNNode) {
        if root.childNode(withName: "htKNFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNFBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBandStandBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKNFShadow(on root: SCNNode) {
        if root.childNode(withName: "htKNFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNFShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBandStandBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBandStandBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
