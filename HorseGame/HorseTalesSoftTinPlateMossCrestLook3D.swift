import SceneKit
import UIKit

/// Soft HT SoftTinPlateMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTinPlateMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDeqBlooms(on: root)
        addDeqStems(on: root)
        addDeqLeaves(on: root)
        addDeqBees(on: root)
        addDeqDew(on: root)
        addDeqGrass(on: root)
        addDeqButterfly(on: root)
        addDeqStone(on: root)
        addDeqSoil(on: root)
        addDeqCloth(on: root)
        addDeqBase(on: root)
        addDeqShadow(on: root)
        polishSoftTinPlateMossCrestMaterials(on: root)
    }

    private static func addDeqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDeqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDeqBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softTinPlateMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDeqStems(on root: SCNNode) {
        if root.childNode(withName: "htDeqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDeqStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softTinPlateMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDeqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDeqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDeqLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softTinPlateMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDeqBees(on root: SCNNode) {
        if root.childNode(withName: "htDeqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDeqBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softTinPlateMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDeqDew(on root: SCNNode) {
        if root.childNode(withName: "htDeqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDeqDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softTinPlateMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDeqGrass(on root: SCNNode) {
        if root.childNode(withName: "htDeqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDeqGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softTinPlateMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDeqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDeqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDeqButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softTinPlateMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDeqStone(on root: SCNNode) {
        if root.childNode(withName: "htDeqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDeqStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softTinPlateMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDeqSoil(on root: SCNNode) {
        if root.childNode(withName: "htDeqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDeqSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTinPlateMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDeqCloth(on root: SCNNode) {
        if root.childNode(withName: "htDeqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDeqCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTinPlateMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDeqBase(on root: SCNNode) {
        if root.childNode(withName: "htDeqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDeqBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTinPlateMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDeqShadow(on root: SCNNode) {
        if root.childNode(withName: "htDeqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDeqShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTinPlateMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTinPlateMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
