import SceneKit
import UIKit

/// Soft HT SoftAxlePinMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAxlePinMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCQOBlooms(on: root)
        addCQOStems(on: root)
        addCQOLeaves(on: root)
        addCQOBees(on: root)
        addCQODew(on: root)
        addCQOGrass(on: root)
        addCQOButterfly(on: root)
        addCQOStone(on: root)
        addCQOSoil(on: root)
        addCQOCloth(on: root)
        addCQOBase(on: root)
        addCQOShadow(on: root)
        polishSoftAxlePinMossCrestMaterials(on: root)
    }

    private static func addCQOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCQOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQOBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softAxlePinMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCQOStems(on root: SCNNode) {
        if root.childNode(withName: "htCQOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQOStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softAxlePinMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCQOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCQOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQOLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softAxlePinMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCQOBees(on root: SCNNode) {
        if root.childNode(withName: "htCQOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQOBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softAxlePinMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCQODew(on root: SCNNode) {
        if root.childNode(withName: "htCQODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQODew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softAxlePinMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCQOGrass(on root: SCNNode) {
        if root.childNode(withName: "htCQOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQOGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softAxlePinMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCQOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCQOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQOButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softAxlePinMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCQOStone(on root: SCNNode) {
        if root.childNode(withName: "htCQOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQOStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softAxlePinMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCQOSoil(on root: SCNNode) {
        if root.childNode(withName: "htCQOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQOSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAxlePinMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCQOCloth(on root: SCNNode) {
        if root.childNode(withName: "htCQOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQOCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAxlePinMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCQOBase(on root: SCNNode) {
        if root.childNode(withName: "htCQOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQOBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAxlePinMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCQOShadow(on root: SCNNode) {
        if root.childNode(withName: "htCQOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQOShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAxlePinMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAxlePinMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
