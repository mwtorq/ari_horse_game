import SceneKit
import UIKit

/// Soft HT SoftKetchupBottleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKetchupBottleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDUSBlooms(on: root)
        addDUSStems(on: root)
        addDUSLeaves(on: root)
        addDUSBees(on: root)
        addDUSDew(on: root)
        addDUSGrass(on: root)
        addDUSButterfly(on: root)
        addDUSStone(on: root)
        addDUSSoil(on: root)
        addDUSCloth(on: root)
        addDUSBase(on: root)
        addDUSShadow(on: root)
        polishSoftKetchupBottleMossCrestMaterials(on: root)
    }

    private static func addDUSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDUSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUSBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softKetchupBottleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDUSStems(on root: SCNNode) {
        if root.childNode(withName: "htDUSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUSStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softKetchupBottleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDUSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDUSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUSLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softKetchupBottleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDUSBees(on root: SCNNode) {
        if root.childNode(withName: "htDUSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUSBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softKetchupBottleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDUSDew(on root: SCNNode) {
        if root.childNode(withName: "htDUSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUSDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softKetchupBottleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDUSGrass(on root: SCNNode) {
        if root.childNode(withName: "htDUSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUSGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softKetchupBottleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDUSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDUSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUSButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softKetchupBottleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDUSStone(on root: SCNNode) {
        if root.childNode(withName: "htDUSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUSStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softKetchupBottleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDUSSoil(on root: SCNNode) {
        if root.childNode(withName: "htDUSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUSSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softKetchupBottleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDUSCloth(on root: SCNNode) {
        if root.childNode(withName: "htDUSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUSCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softKetchupBottleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDUSBase(on root: SCNNode) {
        if root.childNode(withName: "htDUSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUSBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softKetchupBottleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDUSShadow(on root: SCNNode) {
        if root.childNode(withName: "htDUSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUSShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softKetchupBottleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKetchupBottleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
