import SceneKit
import UIKit

/// Soft HT SoftQuickClampMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftQuickClampMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCUOBlooms(on: root)
        addCUOStems(on: root)
        addCUOLeaves(on: root)
        addCUOBees(on: root)
        addCUODew(on: root)
        addCUOGrass(on: root)
        addCUOButterfly(on: root)
        addCUOStone(on: root)
        addCUOSoil(on: root)
        addCUOCloth(on: root)
        addCUOBase(on: root)
        addCUOShadow(on: root)
        polishSoftQuickClampMossCrestMaterials(on: root)
    }

    private static func addCUOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCUOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUOBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softQuickClampMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCUOStems(on root: SCNNode) {
        if root.childNode(withName: "htCUOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUOStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softQuickClampMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCUOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCUOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUOLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softQuickClampMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCUOBees(on root: SCNNode) {
        if root.childNode(withName: "htCUOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUOBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softQuickClampMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCUODew(on root: SCNNode) {
        if root.childNode(withName: "htCUODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUODew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softQuickClampMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCUOGrass(on root: SCNNode) {
        if root.childNode(withName: "htCUOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUOGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softQuickClampMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCUOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCUOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUOButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softQuickClampMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCUOStone(on root: SCNNode) {
        if root.childNode(withName: "htCUOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUOStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softQuickClampMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCUOSoil(on root: SCNNode) {
        if root.childNode(withName: "htCUOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUOSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softQuickClampMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCUOCloth(on root: SCNNode) {
        if root.childNode(withName: "htCUOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUOCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softQuickClampMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCUOBase(on root: SCNNode) {
        if root.childNode(withName: "htCUOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUOBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softQuickClampMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCUOShadow(on root: SCNNode) {
        if root.childNode(withName: "htCUOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUOShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softQuickClampMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftQuickClampMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
