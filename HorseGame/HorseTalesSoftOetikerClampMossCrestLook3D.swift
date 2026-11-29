import SceneKit
import UIKit

/// Soft HT SoftOetikerClampMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOetikerClampMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addETABlooms(on: root)
        addETAStems(on: root)
        addETALeaves(on: root)
        addETABees(on: root)
        addETADew(on: root)
        addETAGrass(on: root)
        addETAButterfly(on: root)
        addETAStone(on: root)
        addETASoil(on: root)
        addETACloth(on: root)
        addETABase(on: root)
        addETAShadow(on: root)
        polishSoftOetikerClampMossCrestMaterials(on: root)
    }

    private static func addETABlooms(on root: SCNNode) {
        if root.childNode(withName: "htETABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETABlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softOetikerClampMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addETAStems(on root: SCNNode) {
        if root.childNode(withName: "htETAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETAStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softOetikerClampMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addETALeaves(on root: SCNNode) {
        if root.childNode(withName: "htETALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETALeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softOetikerClampMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addETABees(on root: SCNNode) {
        if root.childNode(withName: "htETABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETABees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softOetikerClampMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addETADew(on root: SCNNode) {
        if root.childNode(withName: "htETADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETADew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softOetikerClampMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addETAGrass(on root: SCNNode) {
        if root.childNode(withName: "htETAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETAGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softOetikerClampMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addETAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htETAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETAButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softOetikerClampMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addETAStone(on root: SCNNode) {
        if root.childNode(withName: "htETAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETAStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softOetikerClampMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addETASoil(on root: SCNNode) {
        if root.childNode(withName: "htETASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETASoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOetikerClampMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addETACloth(on root: SCNNode) {
        if root.childNode(withName: "htETACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETACloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOetikerClampMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addETABase(on root: SCNNode) {
        if root.childNode(withName: "htETABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETABase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOetikerClampMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addETAShadow(on root: SCNNode) {
        if root.childNode(withName: "htETAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETAShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOetikerClampMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOetikerClampMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
