import SceneKit
import UIKit

/// Soft HT SoftMarigoldMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMarigoldMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIcqBlooms(on: root)
        addIcqStems(on: root)
        addIcqLeaves(on: root)
        addIcqBees(on: root)
        addIcqDew(on: root)
        addIcqGrass(on: root)
        addIcqButterfly(on: root)
        addIcqStone(on: root)
        addIcqSoil(on: root)
        addIcqCloth(on: root)
        addIcqBase(on: root)
        addIcqShadow(on: root)
        polishSoftMarigoldMossCrestMaterials(on: root)
    }

    private static func addIcqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIcqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIcqBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softMarigoldMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIcqStems(on root: SCNNode) {
        if root.childNode(withName: "htIcqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIcqStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softMarigoldMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIcqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIcqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIcqLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softMarigoldMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIcqBees(on root: SCNNode) {
        if root.childNode(withName: "htIcqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIcqBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softMarigoldMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIcqDew(on root: SCNNode) {
        if root.childNode(withName: "htIcqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIcqDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softMarigoldMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIcqGrass(on root: SCNNode) {
        if root.childNode(withName: "htIcqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIcqGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softMarigoldMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIcqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIcqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIcqButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softMarigoldMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIcqStone(on root: SCNNode) {
        if root.childNode(withName: "htIcqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIcqStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softMarigoldMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIcqSoil(on root: SCNNode) {
        if root.childNode(withName: "htIcqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIcqSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMarigoldMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIcqCloth(on root: SCNNode) {
        if root.childNode(withName: "htIcqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIcqCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMarigoldMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIcqBase(on root: SCNNode) {
        if root.childNode(withName: "htIcqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIcqBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMarigoldMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIcqShadow(on root: SCNNode) {
        if root.childNode(withName: "htIcqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIcqShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMarigoldMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMarigoldMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
