import SceneKit
import UIKit

/// Soft HT SoftHogbackMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHogbackMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addZyeBlooms(on: root)
        addZyeStems(on: root)
        addZyeLeaves(on: root)
        addZyeBees(on: root)
        addZyeDew(on: root)
        addZyeGrass(on: root)
        addZyeButterfly(on: root)
        addZyeStone(on: root)
        addZyeSoil(on: root)
        addZyeCloth(on: root)
        addZyeBase(on: root)
        addZyeShadow(on: root)
        polishSoftHogbackMossCrestMaterials(on: root)
    }

    private static func addZyeBlooms(on root: SCNNode) {
        if root.childNode(withName: "htZyeBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZyeBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softHogbackMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZyeStems(on root: SCNNode) {
        if root.childNode(withName: "htZyeStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZyeStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softHogbackMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZyeLeaves(on root: SCNNode) {
        if root.childNode(withName: "htZyeLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZyeLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softHogbackMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addZyeBees(on root: SCNNode) {
        if root.childNode(withName: "htZyeBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZyeBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softHogbackMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZyeDew(on root: SCNNode) {
        if root.childNode(withName: "htZyeDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZyeDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softHogbackMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addZyeGrass(on root: SCNNode) {
        if root.childNode(withName: "htZyeGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZyeGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softHogbackMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addZyeButterfly(on root: SCNNode) {
        if root.childNode(withName: "htZyeButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZyeButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softHogbackMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZyeStone(on root: SCNNode) {
        if root.childNode(withName: "htZyeStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZyeStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softHogbackMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZyeSoil(on root: SCNNode) {
        if root.childNode(withName: "htZyeSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZyeSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHogbackMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZyeCloth(on root: SCNNode) {
        if root.childNode(withName: "htZyeCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZyeCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHogbackMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZyeBase(on root: SCNNode) {
        if root.childNode(withName: "htZyeBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZyeBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHogbackMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZyeShadow(on root: SCNNode) {
        if root.childNode(withName: "htZyeShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZyeShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHogbackMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHogbackMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
