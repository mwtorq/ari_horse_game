import SceneKit
import UIKit

/// Soft HT SoftHedgerowGapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHedgerowGapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWweBlooms(on: root)
        addWweStems(on: root)
        addWweLeaves(on: root)
        addWweBees(on: root)
        addWweDew(on: root)
        addWweGrass(on: root)
        addWweButterfly(on: root)
        addWweStone(on: root)
        addWweSoil(on: root)
        addWweCloth(on: root)
        addWweBase(on: root)
        addWweShadow(on: root)
        polishSoftHedgerowGapMossCrestMaterials(on: root)
    }

    private static func addWweBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWweBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWweBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softHedgerowGapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWweStems(on root: SCNNode) {
        if root.childNode(withName: "htWweStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWweStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softHedgerowGapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWweLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWweLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWweLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softHedgerowGapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWweBees(on root: SCNNode) {
        if root.childNode(withName: "htWweBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWweBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softHedgerowGapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWweDew(on root: SCNNode) {
        if root.childNode(withName: "htWweDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWweDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softHedgerowGapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWweGrass(on root: SCNNode) {
        if root.childNode(withName: "htWweGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWweGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softHedgerowGapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWweButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWweButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWweButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softHedgerowGapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWweStone(on root: SCNNode) {
        if root.childNode(withName: "htWweStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWweStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softHedgerowGapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWweSoil(on root: SCNNode) {
        if root.childNode(withName: "htWweSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWweSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHedgerowGapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWweCloth(on root: SCNNode) {
        if root.childNode(withName: "htWweCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWweCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHedgerowGapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWweBase(on root: SCNNode) {
        if root.childNode(withName: "htWweBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWweBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHedgerowGapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWweShadow(on root: SCNNode) {
        if root.childNode(withName: "htWweShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWweShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHedgerowGapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHedgerowGapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
