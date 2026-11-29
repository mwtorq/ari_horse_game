import SceneKit
import UIKit

/// Soft HT SoftChippingHammerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChippingHammerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCXIBlooms(on: root)
        addCXIStems(on: root)
        addCXILeaves(on: root)
        addCXIBees(on: root)
        addCXIDew(on: root)
        addCXIGrass(on: root)
        addCXIButterfly(on: root)
        addCXIStone(on: root)
        addCXISoil(on: root)
        addCXICloth(on: root)
        addCXIBase(on: root)
        addCXIShadow(on: root)
        polishSoftChippingHammerMossCrestMaterials(on: root)
    }

    private static func addCXIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCXIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXIBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softChippingHammerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXIStems(on root: SCNNode) {
        if root.childNode(withName: "htCXIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXIStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softChippingHammerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCXILeaves(on root: SCNNode) {
        if root.childNode(withName: "htCXILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXILeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softChippingHammerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCXIBees(on root: SCNNode) {
        if root.childNode(withName: "htCXIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXIBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softChippingHammerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXIDew(on root: SCNNode) {
        if root.childNode(withName: "htCXIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXIDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softChippingHammerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCXIGrass(on root: SCNNode) {
        if root.childNode(withName: "htCXIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXIGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softChippingHammerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCXIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCXIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXIButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softChippingHammerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXIStone(on root: SCNNode) {
        if root.childNode(withName: "htCXIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXIStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softChippingHammerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCXISoil(on root: SCNNode) {
        if root.childNode(withName: "htCXISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXISoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softChippingHammerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXICloth(on root: SCNNode) {
        if root.childNode(withName: "htCXICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXICloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softChippingHammerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXIBase(on root: SCNNode) {
        if root.childNode(withName: "htCXIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXIBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softChippingHammerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXIShadow(on root: SCNNode) {
        if root.childNode(withName: "htCXIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXIShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softChippingHammerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChippingHammerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
