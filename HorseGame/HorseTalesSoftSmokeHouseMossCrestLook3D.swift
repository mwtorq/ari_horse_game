import SceneKit
import UIKit

/// Soft HT SoftSmokeHouseMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSmokeHouseMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addARJBlooms(on: root)
        addARJStems(on: root)
        addARJLeaves(on: root)
        addARJBees(on: root)
        addARJDew(on: root)
        addARJGrass(on: root)
        addARJButterfly(on: root)
        addARJStone(on: root)
        addARJSoil(on: root)
        addARJCloth(on: root)
        addARJBase(on: root)
        addARJShadow(on: root)
        polishSoftSmokeHouseMossCrestMaterials(on: root)
    }

    private static func addARJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htARJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARJBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softSmokeHouseMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addARJStems(on root: SCNNode) {
        if root.childNode(withName: "htARJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARJStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softSmokeHouseMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addARJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htARJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARJLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softSmokeHouseMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addARJBees(on root: SCNNode) {
        if root.childNode(withName: "htARJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARJBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softSmokeHouseMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addARJDew(on root: SCNNode) {
        if root.childNode(withName: "htARJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARJDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softSmokeHouseMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addARJGrass(on root: SCNNode) {
        if root.childNode(withName: "htARJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARJGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softSmokeHouseMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addARJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htARJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARJButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softSmokeHouseMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addARJStone(on root: SCNNode) {
        if root.childNode(withName: "htARJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARJStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softSmokeHouseMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addARJSoil(on root: SCNNode) {
        if root.childNode(withName: "htARJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARJSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSmokeHouseMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addARJCloth(on root: SCNNode) {
        if root.childNode(withName: "htARJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARJCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSmokeHouseMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addARJBase(on root: SCNNode) {
        if root.childNode(withName: "htARJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARJBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSmokeHouseMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addARJShadow(on root: SCNNode) {
        if root.childNode(withName: "htARJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARJShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSmokeHouseMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSmokeHouseMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
