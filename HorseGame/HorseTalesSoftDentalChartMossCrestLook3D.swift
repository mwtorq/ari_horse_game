import SceneKit
import UIKit

/// Soft HT SoftDentalChartMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDentalChartMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBDZBlooms(on: root)
        addBDZStems(on: root)
        addBDZLeaves(on: root)
        addBDZBees(on: root)
        addBDZDew(on: root)
        addBDZGrass(on: root)
        addBDZButterfly(on: root)
        addBDZStone(on: root)
        addBDZSoil(on: root)
        addBDZCloth(on: root)
        addBDZBase(on: root)
        addBDZShadow(on: root)
        polishSoftDentalChartMossCrestMaterials(on: root)
    }

    private static func addBDZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBDZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDZBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softDentalChartMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBDZStems(on root: SCNNode) {
        if root.childNode(withName: "htBDZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDZStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softDentalChartMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBDZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBDZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDZLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softDentalChartMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBDZBees(on root: SCNNode) {
        if root.childNode(withName: "htBDZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDZBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softDentalChartMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBDZDew(on root: SCNNode) {
        if root.childNode(withName: "htBDZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDZDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softDentalChartMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBDZGrass(on root: SCNNode) {
        if root.childNode(withName: "htBDZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDZGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softDentalChartMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBDZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBDZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDZButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softDentalChartMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBDZStone(on root: SCNNode) {
        if root.childNode(withName: "htBDZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDZStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softDentalChartMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBDZSoil(on root: SCNNode) {
        if root.childNode(withName: "htBDZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDZSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDentalChartMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBDZCloth(on root: SCNNode) {
        if root.childNode(withName: "htBDZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDZCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDentalChartMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBDZBase(on root: SCNNode) {
        if root.childNode(withName: "htBDZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDZBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDentalChartMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBDZShadow(on root: SCNNode) {
        if root.childNode(withName: "htBDZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDZShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDentalChartMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDentalChartMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
