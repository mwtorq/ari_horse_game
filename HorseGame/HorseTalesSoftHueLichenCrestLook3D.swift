import SceneKit
import UIKit

/// Soft HT SoftHueLichenCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHueLichenCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHueBlooms(on: root)
        addHueStems(on: root)
        addHueLeaves(on: root)
        addHueBees(on: root)
        addHueDew(on: root)
        addHueGrass(on: root)
        addHueButterfly(on: root)
        addHueStone(on: root)
        addHueSoil(on: root)
        addHueCloth(on: root)
        addHueBase(on: root)
        addHueShadow(on: root)
        polishSoftHueLichenCrestMaterials(on: root)
    }

    private static func addHueBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHueBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHueBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softHueLichenCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHueStems(on root: SCNNode) {
        if root.childNode(withName: "htHueStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHueStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softHueLichenCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHueLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHueLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHueLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softHueLichenCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHueBees(on root: SCNNode) {
        if root.childNode(withName: "htHueBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHueBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softHueLichenCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHueDew(on root: SCNNode) {
        if root.childNode(withName: "htHueDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHueDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softHueLichenCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHueGrass(on root: SCNNode) {
        if root.childNode(withName: "htHueGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHueGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softHueLichenCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHueButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHueButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHueButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softHueLichenCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHueStone(on root: SCNNode) {
        if root.childNode(withName: "htHueStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHueStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softHueLichenCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHueSoil(on root: SCNNode) {
        if root.childNode(withName: "htHueSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHueSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHueLichenCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHueCloth(on root: SCNNode) {
        if root.childNode(withName: "htHueCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHueCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHueLichenCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHueBase(on root: SCNNode) {
        if root.childNode(withName: "htHueBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHueBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHueLichenCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHueShadow(on root: SCNNode) {
        if root.childNode(withName: "htHueShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHueShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHueLichenCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHueLichenCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
