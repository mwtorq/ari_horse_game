import SceneKit
import UIKit

/// Soft HT SoftBellBoxBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBellBoxBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFOPBlooms(on: root)
        addFOPStems(on: root)
        addFOPLeaves(on: root)
        addFOPBees(on: root)
        addFOPDew(on: root)
        addFOPGrass(on: root)
        addFOPButterfly(on: root)
        addFOPStone(on: root)
        addFOPSoil(on: root)
        addFOPCloth(on: root)
        addFOPBase(on: root)
        addFOPShadow(on: root)
        polishSoftBellBoxBarnMossCrestMaterials(on: root)
    }

    private static func addFOPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFOPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOPBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBellBoxBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFOPStems(on root: SCNNode) {
        if root.childNode(withName: "htFOPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOPStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBellBoxBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFOPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFOPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOPLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBellBoxBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFOPBees(on root: SCNNode) {
        if root.childNode(withName: "htFOPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOPBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBellBoxBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFOPDew(on root: SCNNode) {
        if root.childNode(withName: "htFOPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOPDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBellBoxBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFOPGrass(on root: SCNNode) {
        if root.childNode(withName: "htFOPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOPGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBellBoxBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFOPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFOPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOPButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBellBoxBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFOPStone(on root: SCNNode) {
        if root.childNode(withName: "htFOPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOPStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBellBoxBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFOPSoil(on root: SCNNode) {
        if root.childNode(withName: "htFOPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOPSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBellBoxBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFOPCloth(on root: SCNNode) {
        if root.childNode(withName: "htFOPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOPCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBellBoxBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFOPBase(on root: SCNNode) {
        if root.childNode(withName: "htFOPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOPBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBellBoxBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFOPShadow(on root: SCNNode) {
        if root.childNode(withName: "htFOPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOPShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBellBoxBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBellBoxBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
