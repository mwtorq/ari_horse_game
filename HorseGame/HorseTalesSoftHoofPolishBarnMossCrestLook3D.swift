import SceneKit
import UIKit

/// Soft HT SoftHoofPolishBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHoofPolishBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFSUBlooms(on: root)
        addFSUStems(on: root)
        addFSULeaves(on: root)
        addFSUBees(on: root)
        addFSUDew(on: root)
        addFSUGrass(on: root)
        addFSUButterfly(on: root)
        addFSUStone(on: root)
        addFSUSoil(on: root)
        addFSUCloth(on: root)
        addFSUBase(on: root)
        addFSUShadow(on: root)
        polishSoftHoofPolishBarnMossCrestMaterials(on: root)
    }

    private static func addFSUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFSUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSUBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softHoofPolishBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSUStems(on root: SCNNode) {
        if root.childNode(withName: "htFSUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSUStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softHoofPolishBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFSULeaves(on root: SCNNode) {
        if root.childNode(withName: "htFSULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSULeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softHoofPolishBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFSUBees(on root: SCNNode) {
        if root.childNode(withName: "htFSUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSUBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softHoofPolishBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSUDew(on root: SCNNode) {
        if root.childNode(withName: "htFSUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSUDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softHoofPolishBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFSUGrass(on root: SCNNode) {
        if root.childNode(withName: "htFSUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSUGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softHoofPolishBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFSUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFSUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSUButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softHoofPolishBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSUStone(on root: SCNNode) {
        if root.childNode(withName: "htFSUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSUStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softHoofPolishBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFSUSoil(on root: SCNNode) {
        if root.childNode(withName: "htFSUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSUSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHoofPolishBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSUCloth(on root: SCNNode) {
        if root.childNode(withName: "htFSUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSUCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHoofPolishBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSUBase(on root: SCNNode) {
        if root.childNode(withName: "htFSUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSUBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHoofPolishBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSUShadow(on root: SCNNode) {
        if root.childNode(withName: "htFSUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSUShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHoofPolishBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHoofPolishBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
