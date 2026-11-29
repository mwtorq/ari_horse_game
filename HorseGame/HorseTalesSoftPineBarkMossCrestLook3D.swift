import SceneKit
import UIKit

/// Soft HT SoftPineBarkMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPineBarkMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDOOBlooms(on: root)
        addDOOStems(on: root)
        addDOOLeaves(on: root)
        addDOOBees(on: root)
        addDOODew(on: root)
        addDOOGrass(on: root)
        addDOOButterfly(on: root)
        addDOOStone(on: root)
        addDOOSoil(on: root)
        addDOOCloth(on: root)
        addDOOBase(on: root)
        addDOOShadow(on: root)
        polishSoftPineBarkMossCrestMaterials(on: root)
    }

    private static func addDOOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDOOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOOBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPineBarkMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDOOStems(on root: SCNNode) {
        if root.childNode(withName: "htDOOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOOStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPineBarkMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDOOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDOOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOOLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPineBarkMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDOOBees(on root: SCNNode) {
        if root.childNode(withName: "htDOOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOOBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPineBarkMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDOODew(on root: SCNNode) {
        if root.childNode(withName: "htDOODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOODew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPineBarkMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDOOGrass(on root: SCNNode) {
        if root.childNode(withName: "htDOOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOOGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPineBarkMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDOOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDOOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOOButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPineBarkMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDOOStone(on root: SCNNode) {
        if root.childNode(withName: "htDOOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOOStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPineBarkMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDOOSoil(on root: SCNNode) {
        if root.childNode(withName: "htDOOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOOSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPineBarkMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDOOCloth(on root: SCNNode) {
        if root.childNode(withName: "htDOOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOOCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPineBarkMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDOOBase(on root: SCNNode) {
        if root.childNode(withName: "htDOOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOOBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPineBarkMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDOOShadow(on root: SCNNode) {
        if root.childNode(withName: "htDOOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOOShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPineBarkMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPineBarkMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
