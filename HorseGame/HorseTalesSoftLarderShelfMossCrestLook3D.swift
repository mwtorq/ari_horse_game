import SceneKit
import UIKit

/// Soft HT SoftLarderShelfMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLarderShelfMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addARVBlooms(on: root)
        addARVStems(on: root)
        addARVLeaves(on: root)
        addARVBees(on: root)
        addARVDew(on: root)
        addARVGrass(on: root)
        addARVButterfly(on: root)
        addARVStone(on: root)
        addARVSoil(on: root)
        addARVCloth(on: root)
        addARVBase(on: root)
        addARVShadow(on: root)
        polishSoftLarderShelfMossCrestMaterials(on: root)
    }

    private static func addARVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htARVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARVBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softLarderShelfMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addARVStems(on root: SCNNode) {
        if root.childNode(withName: "htARVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARVStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softLarderShelfMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addARVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htARVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARVLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softLarderShelfMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addARVBees(on root: SCNNode) {
        if root.childNode(withName: "htARVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARVBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softLarderShelfMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addARVDew(on root: SCNNode) {
        if root.childNode(withName: "htARVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARVDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softLarderShelfMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addARVGrass(on root: SCNNode) {
        if root.childNode(withName: "htARVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARVGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softLarderShelfMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addARVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htARVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARVButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softLarderShelfMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addARVStone(on root: SCNNode) {
        if root.childNode(withName: "htARVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARVStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softLarderShelfMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addARVSoil(on root: SCNNode) {
        if root.childNode(withName: "htARVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARVSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLarderShelfMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addARVCloth(on root: SCNNode) {
        if root.childNode(withName: "htARVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARVCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLarderShelfMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addARVBase(on root: SCNNode) {
        if root.childNode(withName: "htARVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARVBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLarderShelfMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addARVShadow(on root: SCNNode) {
        if root.childNode(withName: "htARVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARVShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLarderShelfMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLarderShelfMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
