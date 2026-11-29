import SceneKit
import UIKit

/// Soft HT SoftKiteFrameMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKiteFrameMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWleBlooms(on: root)
        addWleStems(on: root)
        addWleLeaves(on: root)
        addWleBees(on: root)
        addWleDew(on: root)
        addWleGrass(on: root)
        addWleButterfly(on: root)
        addWleStone(on: root)
        addWleSoil(on: root)
        addWleCloth(on: root)
        addWleBase(on: root)
        addWleShadow(on: root)
        polishSoftKiteFrameMossCrestMaterials(on: root)
    }

    private static func addWleBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWleBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWleBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softKiteFrameMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWleStems(on root: SCNNode) {
        if root.childNode(withName: "htWleStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWleStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softKiteFrameMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWleLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWleLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWleLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softKiteFrameMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWleBees(on root: SCNNode) {
        if root.childNode(withName: "htWleBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWleBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softKiteFrameMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWleDew(on root: SCNNode) {
        if root.childNode(withName: "htWleDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWleDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softKiteFrameMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWleGrass(on root: SCNNode) {
        if root.childNode(withName: "htWleGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWleGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softKiteFrameMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWleButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWleButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWleButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softKiteFrameMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWleStone(on root: SCNNode) {
        if root.childNode(withName: "htWleStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWleStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softKiteFrameMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWleSoil(on root: SCNNode) {
        if root.childNode(withName: "htWleSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWleSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softKiteFrameMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWleCloth(on root: SCNNode) {
        if root.childNode(withName: "htWleCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWleCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softKiteFrameMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWleBase(on root: SCNNode) {
        if root.childNode(withName: "htWleBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWleBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softKiteFrameMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWleShadow(on root: SCNNode) {
        if root.childNode(withName: "htWleShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWleShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softKiteFrameMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKiteFrameMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
