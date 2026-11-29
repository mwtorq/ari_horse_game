import SceneKit
import UIKit

/// Soft HT SoftWashBlazingCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWashBlazingCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWshBlooms(on: root)
        addWshStems(on: root)
        addWshLeaves(on: root)
        addWshBees(on: root)
        addWshDew(on: root)
        addWshGrass(on: root)
        addWshButterfly(on: root)
        addWshStone(on: root)
        addWshSoil(on: root)
        addWshCloth(on: root)
        addWshBase(on: root)
        addWshShadow(on: root)
        polishSoftWashBlazingCrestMaterials(on: root)
    }

    private static func addWshBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWshBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWshBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softWashBlazingCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWshStems(on root: SCNNode) {
        if root.childNode(withName: "htWshStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWshStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softWashBlazingCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWshLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWshLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWshLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softWashBlazingCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWshBees(on root: SCNNode) {
        if root.childNode(withName: "htWshBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWshBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softWashBlazingCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWshDew(on root: SCNNode) {
        if root.childNode(withName: "htWshDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWshDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softWashBlazingCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWshGrass(on root: SCNNode) {
        if root.childNode(withName: "htWshGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWshGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softWashBlazingCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWshButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWshButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWshButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softWashBlazingCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWshStone(on root: SCNNode) {
        if root.childNode(withName: "htWshStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWshStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softWashBlazingCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWshSoil(on root: SCNNode) {
        if root.childNode(withName: "htWshSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWshSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWashBlazingCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWshCloth(on root: SCNNode) {
        if root.childNode(withName: "htWshCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWshCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWashBlazingCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWshBase(on root: SCNNode) {
        if root.childNode(withName: "htWshBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWshBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWashBlazingCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWshShadow(on root: SCNNode) {
        if root.childNode(withName: "htWshShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWshShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWashBlazingCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWashBlazingCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
