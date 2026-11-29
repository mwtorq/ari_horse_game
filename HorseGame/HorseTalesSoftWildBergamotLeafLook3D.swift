import SceneKit
import UIKit

/// Soft HT SoftWildBergamotLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWildBergamotLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addWblBlooms(on: root)
        addWblStems(on: root)
        addWblLeaves(on: root)
        addWblBees(on: root)
        addWblDew(on: root)
        addWblGrass(on: root)
        addWblButterfly(on: root)
        addWblStone(on: root)
        addWblSoil(on: root)
        addWblCloth(on: root)
        addWblBase(on: root)
        addWblShadow(on: root)
        polishSoftWildBergamotLeafMaterials(on: root)
    }

    private static func addWblBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWblBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWblBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softWildBergamotLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.49 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWblStems(on root: SCNNode) {
        if root.childNode(withName: "htWblStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWblStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softWildBergamotLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.49 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWblLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWblLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWblLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softWildBergamotLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.44)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWblBees(on root: SCNNode) {
        if root.childNode(withName: "htWblBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWblBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softWildBergamotLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.59)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWblDew(on root: SCNNode) {
        if root.childNode(withName: "htWblDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWblDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softWildBergamotLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.54)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWblGrass(on root: SCNNode) {
        if root.childNode(withName: "htWblGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWblGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softWildBergamotLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.39)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWblButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWblButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWblButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softWildBergamotLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.64)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWblStone(on root: SCNNode) {
        if root.childNode(withName: "htWblStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWblStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softWildBergamotLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.64)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWblSoil(on root: SCNNode) {
        if root.childNode(withName: "htWblSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWblSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWildBergamotLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.54)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWblCloth(on root: SCNNode) {
        if root.childNode(withName: "htWblCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWblCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWildBergamotLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.54)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWblBase(on root: SCNNode) {
        if root.childNode(withName: "htWblBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWblBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWildBergamotLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.54)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWblShadow(on root: SCNNode) {
        if root.childNode(withName: "htWblShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWblShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWildBergamotLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.54)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWildBergamotLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
