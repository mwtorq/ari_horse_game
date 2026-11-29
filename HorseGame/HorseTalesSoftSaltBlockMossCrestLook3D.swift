import SceneKit
import UIKit

/// Soft HT SoftSaltBlockMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaltBlockMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEweBlooms(on: root)
        addEweStems(on: root)
        addEweLeaves(on: root)
        addEweBees(on: root)
        addEweDew(on: root)
        addEweGrass(on: root)
        addEweButterfly(on: root)
        addEweStone(on: root)
        addEweSoil(on: root)
        addEweCloth(on: root)
        addEweBase(on: root)
        addEweShadow(on: root)
        polishSoftSaltBlockMossCrestMaterials(on: root)
    }

    private static func addEweBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEweBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEweBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaltBlockMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEweStems(on root: SCNNode) {
        if root.childNode(withName: "htEweStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEweStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaltBlockMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEweLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEweLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEweLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaltBlockMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEweBees(on root: SCNNode) {
        if root.childNode(withName: "htEweBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEweBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaltBlockMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEweDew(on root: SCNNode) {
        if root.childNode(withName: "htEweDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEweDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaltBlockMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEweGrass(on root: SCNNode) {
        if root.childNode(withName: "htEweGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEweGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaltBlockMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEweButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEweButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEweButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaltBlockMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEweStone(on root: SCNNode) {
        if root.childNode(withName: "htEweStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEweStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaltBlockMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEweSoil(on root: SCNNode) {
        if root.childNode(withName: "htEweSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEweSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSaltBlockMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEweCloth(on root: SCNNode) {
        if root.childNode(withName: "htEweCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEweCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSaltBlockMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEweBase(on root: SCNNode) {
        if root.childNode(withName: "htEweBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEweBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSaltBlockMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEweShadow(on root: SCNNode) {
        if root.childNode(withName: "htEweShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEweShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSaltBlockMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaltBlockMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
