import SceneKit
import UIKit

/// Soft HT SoftPlaqueGreenBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPlaqueGreenBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIXPBlooms(on: root)
        addIXPStems(on: root)
        addIXPLeaves(on: root)
        addIXPBees(on: root)
        addIXPDew(on: root)
        addIXPGrass(on: root)
        addIXPButterfly(on: root)
        addIXPStone(on: root)
        addIXPSoil(on: root)
        addIXPCloth(on: root)
        addIXPBase(on: root)
        addIXPShadow(on: root)
        polishSoftPlaqueGreenBarnMossCrestMaterials(on: root)
    }

    private static func addIXPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIXPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXPBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPlaqueGreenBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIXPStems(on root: SCNNode) {
        if root.childNode(withName: "htIXPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXPStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPlaqueGreenBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIXPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIXPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXPLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPlaqueGreenBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIXPBees(on root: SCNNode) {
        if root.childNode(withName: "htIXPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXPBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPlaqueGreenBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIXPDew(on root: SCNNode) {
        if root.childNode(withName: "htIXPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXPDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPlaqueGreenBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIXPGrass(on root: SCNNode) {
        if root.childNode(withName: "htIXPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXPGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPlaqueGreenBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIXPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIXPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXPButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPlaqueGreenBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIXPStone(on root: SCNNode) {
        if root.childNode(withName: "htIXPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXPStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPlaqueGreenBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIXPSoil(on root: SCNNode) {
        if root.childNode(withName: "htIXPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXPSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPlaqueGreenBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIXPCloth(on root: SCNNode) {
        if root.childNode(withName: "htIXPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXPCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPlaqueGreenBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIXPBase(on root: SCNNode) {
        if root.childNode(withName: "htIXPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXPBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPlaqueGreenBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIXPShadow(on root: SCNNode) {
        if root.childNode(withName: "htIXPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXPShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPlaqueGreenBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPlaqueGreenBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
