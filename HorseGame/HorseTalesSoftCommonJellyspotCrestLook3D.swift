import SceneKit
import UIKit

/// Soft HT SoftCommonJellyspotCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCommonJellyspotCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHaxBlooms(on: root)
        addHaxStems(on: root)
        addHaxLeaves(on: root)
        addHaxBees(on: root)
        addHaxDew(on: root)
        addHaxGrass(on: root)
        addHaxButterfly(on: root)
        addHaxStone(on: root)
        addHaxSoil(on: root)
        addHaxCloth(on: root)
        addHaxBase(on: root)
        addHaxShadow(on: root)
        polishSoftCommonJellyspotCrestMaterials(on: root)
    }

    private static func addHaxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHaxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHaxBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCommonJellyspotCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHaxStems(on root: SCNNode) {
        if root.childNode(withName: "htHaxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHaxStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCommonJellyspotCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHaxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHaxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHaxLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCommonJellyspotCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHaxBees(on root: SCNNode) {
        if root.childNode(withName: "htHaxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHaxBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCommonJellyspotCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHaxDew(on root: SCNNode) {
        if root.childNode(withName: "htHaxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHaxDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCommonJellyspotCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHaxGrass(on root: SCNNode) {
        if root.childNode(withName: "htHaxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHaxGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCommonJellyspotCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHaxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHaxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHaxButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCommonJellyspotCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHaxStone(on root: SCNNode) {
        if root.childNode(withName: "htHaxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHaxStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCommonJellyspotCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHaxSoil(on root: SCNNode) {
        if root.childNode(withName: "htHaxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHaxSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCommonJellyspotCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHaxCloth(on root: SCNNode) {
        if root.childNode(withName: "htHaxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHaxCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCommonJellyspotCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHaxBase(on root: SCNNode) {
        if root.childNode(withName: "htHaxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHaxBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCommonJellyspotCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHaxShadow(on root: SCNNode) {
        if root.childNode(withName: "htHaxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHaxShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCommonJellyspotCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCommonJellyspotCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
