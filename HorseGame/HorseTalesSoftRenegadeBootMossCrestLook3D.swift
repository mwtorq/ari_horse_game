import SceneKit
import UIKit

/// Soft HT SoftRenegadeBootMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRenegadeBootMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCHQBlooms(on: root)
        addCHQStems(on: root)
        addCHQLeaves(on: root)
        addCHQBees(on: root)
        addCHQDew(on: root)
        addCHQGrass(on: root)
        addCHQButterfly(on: root)
        addCHQStone(on: root)
        addCHQSoil(on: root)
        addCHQCloth(on: root)
        addCHQBase(on: root)
        addCHQShadow(on: root)
        polishSoftRenegadeBootMossCrestMaterials(on: root)
    }

    private static func addCHQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCHQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHQBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softRenegadeBootMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCHQStems(on root: SCNNode) {
        if root.childNode(withName: "htCHQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHQStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softRenegadeBootMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCHQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCHQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHQLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softRenegadeBootMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCHQBees(on root: SCNNode) {
        if root.childNode(withName: "htCHQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHQBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softRenegadeBootMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCHQDew(on root: SCNNode) {
        if root.childNode(withName: "htCHQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHQDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softRenegadeBootMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCHQGrass(on root: SCNNode) {
        if root.childNode(withName: "htCHQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHQGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softRenegadeBootMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCHQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCHQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHQButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softRenegadeBootMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCHQStone(on root: SCNNode) {
        if root.childNode(withName: "htCHQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHQStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softRenegadeBootMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCHQSoil(on root: SCNNode) {
        if root.childNode(withName: "htCHQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHQSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRenegadeBootMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCHQCloth(on root: SCNNode) {
        if root.childNode(withName: "htCHQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHQCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRenegadeBootMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCHQBase(on root: SCNNode) {
        if root.childNode(withName: "htCHQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHQBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRenegadeBootMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCHQShadow(on root: SCNNode) {
        if root.childNode(withName: "htCHQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHQShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRenegadeBootMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRenegadeBootMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
