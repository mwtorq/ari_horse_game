import SceneKit
import UIKit

/// Soft HT SoftShieldMountBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShieldMountBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJPPBlooms(on: root)
        addJPPStems(on: root)
        addJPPLeaves(on: root)
        addJPPBees(on: root)
        addJPPDew(on: root)
        addJPPGrass(on: root)
        addJPPButterfly(on: root)
        addJPPStone(on: root)
        addJPPSoil(on: root)
        addJPPCloth(on: root)
        addJPPBase(on: root)
        addJPPShadow(on: root)
        polishSoftShieldMountBarnMossCrestMaterials(on: root)
    }

    private static func addJPPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJPPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPPBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softShieldMountBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJPPStems(on root: SCNNode) {
        if root.childNode(withName: "htJPPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPPStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softShieldMountBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJPPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJPPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPPLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softShieldMountBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJPPBees(on root: SCNNode) {
        if root.childNode(withName: "htJPPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPPBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softShieldMountBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJPPDew(on root: SCNNode) {
        if root.childNode(withName: "htJPPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPPDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softShieldMountBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJPPGrass(on root: SCNNode) {
        if root.childNode(withName: "htJPPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPPGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softShieldMountBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJPPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJPPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPPButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softShieldMountBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJPPStone(on root: SCNNode) {
        if root.childNode(withName: "htJPPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPPStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softShieldMountBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJPPSoil(on root: SCNNode) {
        if root.childNode(withName: "htJPPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPPSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softShieldMountBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJPPCloth(on root: SCNNode) {
        if root.childNode(withName: "htJPPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPPCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softShieldMountBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJPPBase(on root: SCNNode) {
        if root.childNode(withName: "htJPPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPPBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softShieldMountBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJPPShadow(on root: SCNNode) {
        if root.childNode(withName: "htJPPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPPShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softShieldMountBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShieldMountBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
