import SceneKit
import UIKit

/// Soft HT SoftBloodrootBedMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBloodrootBedMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addUajBlooms(on: root)
        addUajStems(on: root)
        addUajLeaves(on: root)
        addUajBees(on: root)
        addUajDew(on: root)
        addUajGrass(on: root)
        addUajButterfly(on: root)
        addUajStone(on: root)
        addUajSoil(on: root)
        addUajCloth(on: root)
        addUajBase(on: root)
        addUajShadow(on: root)
        polishSoftBloodrootBedMossCrestMaterials(on: root)
    }

    private static func addUajBlooms(on root: SCNNode) {
        if root.childNode(withName: "htUajBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUajBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBloodrootBedMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUajStems(on root: SCNNode) {
        if root.childNode(withName: "htUajStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUajStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBloodrootBedMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUajLeaves(on root: SCNNode) {
        if root.childNode(withName: "htUajLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUajLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBloodrootBedMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addUajBees(on root: SCNNode) {
        if root.childNode(withName: "htUajBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUajBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBloodrootBedMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUajDew(on root: SCNNode) {
        if root.childNode(withName: "htUajDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUajDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBloodrootBedMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addUajGrass(on root: SCNNode) {
        if root.childNode(withName: "htUajGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUajGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBloodrootBedMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addUajButterfly(on root: SCNNode) {
        if root.childNode(withName: "htUajButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUajButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBloodrootBedMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUajStone(on root: SCNNode) {
        if root.childNode(withName: "htUajStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUajStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBloodrootBedMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUajSoil(on root: SCNNode) {
        if root.childNode(withName: "htUajSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUajSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBloodrootBedMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUajCloth(on root: SCNNode) {
        if root.childNode(withName: "htUajCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUajCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBloodrootBedMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUajBase(on root: SCNNode) {
        if root.childNode(withName: "htUajBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUajBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBloodrootBedMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUajShadow(on root: SCNNode) {
        if root.childNode(withName: "htUajShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUajShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBloodrootBedMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBloodrootBedMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
