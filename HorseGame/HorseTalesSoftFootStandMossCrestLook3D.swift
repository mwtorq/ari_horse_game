import SceneKit
import UIKit

/// Soft HT SoftFootStandMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFootStandMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCDFBlooms(on: root)
        addCDFStems(on: root)
        addCDFLeaves(on: root)
        addCDFBees(on: root)
        addCDFDew(on: root)
        addCDFGrass(on: root)
        addCDFButterfly(on: root)
        addCDFStone(on: root)
        addCDFSoil(on: root)
        addCDFCloth(on: root)
        addCDFBase(on: root)
        addCDFShadow(on: root)
        polishSoftFootStandMossCrestMaterials(on: root)
    }

    private static func addCDFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCDFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDFBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFootStandMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCDFStems(on root: SCNNode) {
        if root.childNode(withName: "htCDFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDFStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFootStandMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCDFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCDFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDFLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFootStandMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCDFBees(on root: SCNNode) {
        if root.childNode(withName: "htCDFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDFBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFootStandMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCDFDew(on root: SCNNode) {
        if root.childNode(withName: "htCDFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDFDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFootStandMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCDFGrass(on root: SCNNode) {
        if root.childNode(withName: "htCDFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDFGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFootStandMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCDFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCDFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDFButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFootStandMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCDFStone(on root: SCNNode) {
        if root.childNode(withName: "htCDFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDFStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFootStandMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCDFSoil(on root: SCNNode) {
        if root.childNode(withName: "htCDFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDFSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFootStandMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCDFCloth(on root: SCNNode) {
        if root.childNode(withName: "htCDFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDFCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFootStandMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCDFBase(on root: SCNNode) {
        if root.childNode(withName: "htCDFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDFBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFootStandMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCDFShadow(on root: SCNNode) {
        if root.childNode(withName: "htCDFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDFShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFootStandMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFootStandMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
