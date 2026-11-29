import SceneKit
import UIKit

/// Soft HT SoftFrenchTumblerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFrenchTumblerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBRVBlooms(on: root)
        addBRVStems(on: root)
        addBRVLeaves(on: root)
        addBRVBees(on: root)
        addBRVDew(on: root)
        addBRVGrass(on: root)
        addBRVButterfly(on: root)
        addBRVStone(on: root)
        addBRVSoil(on: root)
        addBRVCloth(on: root)
        addBRVBase(on: root)
        addBRVShadow(on: root)
        polishSoftFrenchTumblerMossCrestMaterials(on: root)
    }

    private static func addBRVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBRVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRVBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFrenchTumblerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBRVStems(on root: SCNNode) {
        if root.childNode(withName: "htBRVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRVStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFrenchTumblerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBRVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBRVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRVLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFrenchTumblerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBRVBees(on root: SCNNode) {
        if root.childNode(withName: "htBRVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRVBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFrenchTumblerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBRVDew(on root: SCNNode) {
        if root.childNode(withName: "htBRVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRVDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFrenchTumblerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBRVGrass(on root: SCNNode) {
        if root.childNode(withName: "htBRVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRVGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFrenchTumblerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBRVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBRVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRVButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFrenchTumblerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBRVStone(on root: SCNNode) {
        if root.childNode(withName: "htBRVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRVStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFrenchTumblerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBRVSoil(on root: SCNNode) {
        if root.childNode(withName: "htBRVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRVSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFrenchTumblerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBRVCloth(on root: SCNNode) {
        if root.childNode(withName: "htBRVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRVCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFrenchTumblerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBRVBase(on root: SCNNode) {
        if root.childNode(withName: "htBRVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRVBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFrenchTumblerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBRVShadow(on root: SCNNode) {
        if root.childNode(withName: "htBRVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRVShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFrenchTumblerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFrenchTumblerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
