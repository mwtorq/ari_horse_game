import SceneKit
import UIKit

/// Soft HT SoftInkBronzeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftInkBronzeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJLABlooms(on: root)
        addJLAStems(on: root)
        addJLALeaves(on: root)
        addJLABees(on: root)
        addJLADew(on: root)
        addJLAGrass(on: root)
        addJLAButterfly(on: root)
        addJLAStone(on: root)
        addJLASoil(on: root)
        addJLACloth(on: root)
        addJLABase(on: root)
        addJLAShadow(on: root)
        polishSoftInkBronzeBarnMossCrestMaterials(on: root)
    }

    private static func addJLABlooms(on root: SCNNode) {
        if root.childNode(withName: "htJLABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLABlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softInkBronzeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLAStems(on root: SCNNode) {
        if root.childNode(withName: "htJLAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLAStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softInkBronzeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJLALeaves(on root: SCNNode) {
        if root.childNode(withName: "htJLALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLALeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softInkBronzeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJLABees(on root: SCNNode) {
        if root.childNode(withName: "htJLABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLABees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softInkBronzeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLADew(on root: SCNNode) {
        if root.childNode(withName: "htJLADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLADew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softInkBronzeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJLAGrass(on root: SCNNode) {
        if root.childNode(withName: "htJLAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLAGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softInkBronzeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJLAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJLAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLAButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softInkBronzeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLAStone(on root: SCNNode) {
        if root.childNode(withName: "htJLAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLAStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softInkBronzeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJLASoil(on root: SCNNode) {
        if root.childNode(withName: "htJLASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLASoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softInkBronzeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLACloth(on root: SCNNode) {
        if root.childNode(withName: "htJLACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLACloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softInkBronzeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLABase(on root: SCNNode) {
        if root.childNode(withName: "htJLABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLABase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softInkBronzeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLAShadow(on root: SCNNode) {
        if root.childNode(withName: "htJLAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLAShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softInkBronzeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftInkBronzeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
