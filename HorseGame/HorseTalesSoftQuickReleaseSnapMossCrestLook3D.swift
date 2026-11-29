import SceneKit
import UIKit

/// Soft HT SoftQuickReleaseSnapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftQuickReleaseSnapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFREBlooms(on: root)
        addFREStems(on: root)
        addFRELeaves(on: root)
        addFREBees(on: root)
        addFREDew(on: root)
        addFREGrass(on: root)
        addFREButterfly(on: root)
        addFREStone(on: root)
        addFRESoil(on: root)
        addFRECloth(on: root)
        addFREBase(on: root)
        addFREShadow(on: root)
        polishSoftQuickReleaseSnapMossCrestMaterials(on: root)
    }

    private static func addFREBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFREBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFREBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softQuickReleaseSnapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFREStems(on root: SCNNode) {
        if root.childNode(withName: "htFREStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFREStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softQuickReleaseSnapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFRELeaves(on root: SCNNode) {
        if root.childNode(withName: "htFRELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRELeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softQuickReleaseSnapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFREBees(on root: SCNNode) {
        if root.childNode(withName: "htFREBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFREBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softQuickReleaseSnapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFREDew(on root: SCNNode) {
        if root.childNode(withName: "htFREDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFREDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softQuickReleaseSnapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFREGrass(on root: SCNNode) {
        if root.childNode(withName: "htFREGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFREGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softQuickReleaseSnapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFREButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFREButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFREButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softQuickReleaseSnapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFREStone(on root: SCNNode) {
        if root.childNode(withName: "htFREStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFREStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softQuickReleaseSnapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFRESoil(on root: SCNNode) {
        if root.childNode(withName: "htFRESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRESoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softQuickReleaseSnapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFRECloth(on root: SCNNode) {
        if root.childNode(withName: "htFRECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRECloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softQuickReleaseSnapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFREBase(on root: SCNNode) {
        if root.childNode(withName: "htFREBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFREBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softQuickReleaseSnapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFREShadow(on root: SCNNode) {
        if root.childNode(withName: "htFREShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFREShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softQuickReleaseSnapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftQuickReleaseSnapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
