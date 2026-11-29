import SceneKit
import UIKit

/// Soft HT SoftFarrierLogMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFarrierLogMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBDVBlooms(on: root)
        addBDVStems(on: root)
        addBDVLeaves(on: root)
        addBDVBees(on: root)
        addBDVDew(on: root)
        addBDVGrass(on: root)
        addBDVButterfly(on: root)
        addBDVStone(on: root)
        addBDVSoil(on: root)
        addBDVCloth(on: root)
        addBDVBase(on: root)
        addBDVShadow(on: root)
        polishSoftFarrierLogMossCrestMaterials(on: root)
    }

    private static func addBDVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBDVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDVBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softFarrierLogMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBDVStems(on root: SCNNode) {
        if root.childNode(withName: "htBDVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDVStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softFarrierLogMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBDVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBDVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDVLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softFarrierLogMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBDVBees(on root: SCNNode) {
        if root.childNode(withName: "htBDVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDVBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softFarrierLogMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBDVDew(on root: SCNNode) {
        if root.childNode(withName: "htBDVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDVDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softFarrierLogMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBDVGrass(on root: SCNNode) {
        if root.childNode(withName: "htBDVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDVGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softFarrierLogMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBDVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBDVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDVButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softFarrierLogMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBDVStone(on root: SCNNode) {
        if root.childNode(withName: "htBDVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDVStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softFarrierLogMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBDVSoil(on root: SCNNode) {
        if root.childNode(withName: "htBDVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDVSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFarrierLogMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBDVCloth(on root: SCNNode) {
        if root.childNode(withName: "htBDVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDVCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFarrierLogMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBDVBase(on root: SCNNode) {
        if root.childNode(withName: "htBDVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDVBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFarrierLogMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBDVShadow(on root: SCNNode) {
        if root.childNode(withName: "htBDVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDVShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFarrierLogMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFarrierLogMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
