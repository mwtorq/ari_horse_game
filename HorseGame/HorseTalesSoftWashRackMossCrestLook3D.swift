import SceneKit
import UIKit

/// Soft HT SoftWashRackMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWashRackMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addASVBlooms(on: root)
        addASVStems(on: root)
        addASVLeaves(on: root)
        addASVBees(on: root)
        addASVDew(on: root)
        addASVGrass(on: root)
        addASVButterfly(on: root)
        addASVStone(on: root)
        addASVSoil(on: root)
        addASVCloth(on: root)
        addASVBase(on: root)
        addASVShadow(on: root)
        polishSoftWashRackMossCrestMaterials(on: root)
    }

    private static func addASVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htASVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASVBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softWashRackMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addASVStems(on root: SCNNode) {
        if root.childNode(withName: "htASVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASVStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softWashRackMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addASVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htASVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASVLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softWashRackMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addASVBees(on root: SCNNode) {
        if root.childNode(withName: "htASVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASVBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softWashRackMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addASVDew(on root: SCNNode) {
        if root.childNode(withName: "htASVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASVDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softWashRackMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addASVGrass(on root: SCNNode) {
        if root.childNode(withName: "htASVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASVGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softWashRackMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addASVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htASVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASVButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softWashRackMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addASVStone(on root: SCNNode) {
        if root.childNode(withName: "htASVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASVStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softWashRackMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addASVSoil(on root: SCNNode) {
        if root.childNode(withName: "htASVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASVSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWashRackMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addASVCloth(on root: SCNNode) {
        if root.childNode(withName: "htASVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASVCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWashRackMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addASVBase(on root: SCNNode) {
        if root.childNode(withName: "htASVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASVBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWashRackMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addASVShadow(on root: SCNNode) {
        if root.childNode(withName: "htASVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASVShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWashRackMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWashRackMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
