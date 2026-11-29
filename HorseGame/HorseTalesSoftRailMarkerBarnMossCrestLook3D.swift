import SceneKit
import UIKit

/// Soft HT SoftRailMarkerBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRailMarkerBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFNFBlooms(on: root)
        addFNFStems(on: root)
        addFNFLeaves(on: root)
        addFNFBees(on: root)
        addFNFDew(on: root)
        addFNFGrass(on: root)
        addFNFButterfly(on: root)
        addFNFStone(on: root)
        addFNFSoil(on: root)
        addFNFCloth(on: root)
        addFNFBase(on: root)
        addFNFShadow(on: root)
        polishSoftRailMarkerBarnMossCrestMaterials(on: root)
    }

    private static func addFNFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFNFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNFBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRailMarkerBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFNFStems(on root: SCNNode) {
        if root.childNode(withName: "htFNFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNFStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRailMarkerBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFNFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFNFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNFLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRailMarkerBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFNFBees(on root: SCNNode) {
        if root.childNode(withName: "htFNFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNFBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRailMarkerBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFNFDew(on root: SCNNode) {
        if root.childNode(withName: "htFNFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNFDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRailMarkerBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFNFGrass(on root: SCNNode) {
        if root.childNode(withName: "htFNFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNFGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRailMarkerBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFNFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFNFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNFButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRailMarkerBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFNFStone(on root: SCNNode) {
        if root.childNode(withName: "htFNFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNFStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRailMarkerBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFNFSoil(on root: SCNNode) {
        if root.childNode(withName: "htFNFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNFSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRailMarkerBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFNFCloth(on root: SCNNode) {
        if root.childNode(withName: "htFNFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNFCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRailMarkerBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFNFBase(on root: SCNNode) {
        if root.childNode(withName: "htFNFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNFBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRailMarkerBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFNFShadow(on root: SCNNode) {
        if root.childNode(withName: "htFNFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNFShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRailMarkerBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRailMarkerBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
