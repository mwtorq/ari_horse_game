import SceneKit
import UIKit

/// Soft HT SoftBeechMushroomCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBeechMushroomCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAccBlooms(on: root)
        addAccStems(on: root)
        addAccLeaves(on: root)
        addAccBees(on: root)
        addAccDew(on: root)
        addAccGrass(on: root)
        addAccButterfly(on: root)
        addAccStone(on: root)
        addAccSoil(on: root)
        addAccCloth(on: root)
        addAccBase(on: root)
        addAccShadow(on: root)
        polishSoftBeechMushroomCrestMaterials(on: root)
    }

    private static func addAccBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAccBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAccBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBeechMushroomCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAccStems(on root: SCNNode) {
        if root.childNode(withName: "htAccStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAccStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBeechMushroomCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAccLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAccLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAccLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBeechMushroomCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAccBees(on root: SCNNode) {
        if root.childNode(withName: "htAccBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAccBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBeechMushroomCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAccDew(on root: SCNNode) {
        if root.childNode(withName: "htAccDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAccDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBeechMushroomCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAccGrass(on root: SCNNode) {
        if root.childNode(withName: "htAccGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAccGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBeechMushroomCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAccButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAccButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAccButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBeechMushroomCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAccStone(on root: SCNNode) {
        if root.childNode(withName: "htAccStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAccStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBeechMushroomCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAccSoil(on root: SCNNode) {
        if root.childNode(withName: "htAccSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAccSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBeechMushroomCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAccCloth(on root: SCNNode) {
        if root.childNode(withName: "htAccCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAccCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBeechMushroomCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAccBase(on root: SCNNode) {
        if root.childNode(withName: "htAccBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAccBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBeechMushroomCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAccShadow(on root: SCNNode) {
        if root.childNode(withName: "htAccShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAccShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBeechMushroomCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBeechMushroomCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
