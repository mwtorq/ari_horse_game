import SceneKit
import UIKit

/// Soft HT SoftDropNosebandMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDropNosebandMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFIVBlooms(on: root)
        addFIVStems(on: root)
        addFIVLeaves(on: root)
        addFIVBees(on: root)
        addFIVDew(on: root)
        addFIVGrass(on: root)
        addFIVButterfly(on: root)
        addFIVStone(on: root)
        addFIVSoil(on: root)
        addFIVCloth(on: root)
        addFIVBase(on: root)
        addFIVShadow(on: root)
        polishSoftDropNosebandMossCrestMaterials(on: root)
    }

    private static func addFIVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFIVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIVBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softDropNosebandMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFIVStems(on root: SCNNode) {
        if root.childNode(withName: "htFIVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIVStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softDropNosebandMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFIVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFIVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIVLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softDropNosebandMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFIVBees(on root: SCNNode) {
        if root.childNode(withName: "htFIVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIVBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softDropNosebandMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFIVDew(on root: SCNNode) {
        if root.childNode(withName: "htFIVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIVDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softDropNosebandMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFIVGrass(on root: SCNNode) {
        if root.childNode(withName: "htFIVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIVGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softDropNosebandMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFIVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFIVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIVButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softDropNosebandMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFIVStone(on root: SCNNode) {
        if root.childNode(withName: "htFIVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIVStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softDropNosebandMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFIVSoil(on root: SCNNode) {
        if root.childNode(withName: "htFIVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIVSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDropNosebandMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFIVCloth(on root: SCNNode) {
        if root.childNode(withName: "htFIVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIVCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDropNosebandMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFIVBase(on root: SCNNode) {
        if root.childNode(withName: "htFIVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIVBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDropNosebandMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFIVShadow(on root: SCNNode) {
        if root.childNode(withName: "htFIVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIVShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDropNosebandMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDropNosebandMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
