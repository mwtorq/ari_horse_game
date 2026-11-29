import SceneKit
import UIKit

/// Soft HT SoftLipBronzeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLipBronzeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKKWBlooms(on: root)
        addKKWStems(on: root)
        addKKWLeaves(on: root)
        addKKWBees(on: root)
        addKKWDew(on: root)
        addKKWGrass(on: root)
        addKKWButterfly(on: root)
        addKKWStone(on: root)
        addKKWSoil(on: root)
        addKKWCloth(on: root)
        addKKWBase(on: root)
        addKKWShadow(on: root)
        polishSoftLipBronzeBarnMossCrestMaterials(on: root)
    }

    private static func addKKWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKKWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKWBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softLipBronzeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKKWStems(on root: SCNNode) {
        if root.childNode(withName: "htKKWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKWStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softLipBronzeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKKWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKKWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKWLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softLipBronzeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKKWBees(on root: SCNNode) {
        if root.childNode(withName: "htKKWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKWBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softLipBronzeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKKWDew(on root: SCNNode) {
        if root.childNode(withName: "htKKWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKWDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softLipBronzeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKKWGrass(on root: SCNNode) {
        if root.childNode(withName: "htKKWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKWGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softLipBronzeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKKWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKKWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKWButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softLipBronzeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKKWStone(on root: SCNNode) {
        if root.childNode(withName: "htKKWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKWStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softLipBronzeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKKWSoil(on root: SCNNode) {
        if root.childNode(withName: "htKKWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKWSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLipBronzeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKKWCloth(on root: SCNNode) {
        if root.childNode(withName: "htKKWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKWCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLipBronzeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKKWBase(on root: SCNNode) {
        if root.childNode(withName: "htKKWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKWBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLipBronzeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKKWShadow(on root: SCNNode) {
        if root.childNode(withName: "htKKWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKWShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLipBronzeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLipBronzeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
