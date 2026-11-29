import SceneKit
import UIKit

/// Soft HT SoftHawkPerchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHawkPerchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFwqBlooms(on: root)
        addFwqStems(on: root)
        addFwqLeaves(on: root)
        addFwqBees(on: root)
        addFwqDew(on: root)
        addFwqGrass(on: root)
        addFwqButterfly(on: root)
        addFwqStone(on: root)
        addFwqSoil(on: root)
        addFwqCloth(on: root)
        addFwqBase(on: root)
        addFwqShadow(on: root)
        polishSoftHawkPerchMossCrestMaterials(on: root)
    }

    private static func addFwqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFwqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFwqBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softHawkPerchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFwqStems(on root: SCNNode) {
        if root.childNode(withName: "htFwqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFwqStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softHawkPerchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFwqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFwqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFwqLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softHawkPerchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFwqBees(on root: SCNNode) {
        if root.childNode(withName: "htFwqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFwqBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softHawkPerchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFwqDew(on root: SCNNode) {
        if root.childNode(withName: "htFwqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFwqDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softHawkPerchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFwqGrass(on root: SCNNode) {
        if root.childNode(withName: "htFwqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFwqGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softHawkPerchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFwqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFwqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFwqButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softHawkPerchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFwqStone(on root: SCNNode) {
        if root.childNode(withName: "htFwqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFwqStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softHawkPerchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFwqSoil(on root: SCNNode) {
        if root.childNode(withName: "htFwqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFwqSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHawkPerchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFwqCloth(on root: SCNNode) {
        if root.childNode(withName: "htFwqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFwqCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHawkPerchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFwqBase(on root: SCNNode) {
        if root.childNode(withName: "htFwqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFwqBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHawkPerchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFwqShadow(on root: SCNNode) {
        if root.childNode(withName: "htFwqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFwqShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHawkPerchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHawkPerchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
