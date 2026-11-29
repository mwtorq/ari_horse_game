import SceneKit
import UIKit

/// Soft HT SoftPrairieJunegrassCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPrairieJunegrassCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addVppBlooms(on: root)
        addVppStems(on: root)
        addVppLeaves(on: root)
        addVppBees(on: root)
        addVppDew(on: root)
        addVppGrass(on: root)
        addVppButterfly(on: root)
        addVppStone(on: root)
        addVppSoil(on: root)
        addVppCloth(on: root)
        addVppBase(on: root)
        addVppShadow(on: root)
        polishSoftPrairieJunegrassCrestMaterials(on: root)
    }

    private static func addVppBlooms(on root: SCNNode) {
        if root.childNode(withName: "htVppBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVppBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softPrairieJunegrassCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVppStems(on root: SCNNode) {
        if root.childNode(withName: "htVppStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVppStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softPrairieJunegrassCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVppLeaves(on root: SCNNode) {
        if root.childNode(withName: "htVppLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVppLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softPrairieJunegrassCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addVppBees(on root: SCNNode) {
        if root.childNode(withName: "htVppBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVppBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softPrairieJunegrassCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVppDew(on root: SCNNode) {
        if root.childNode(withName: "htVppDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVppDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softPrairieJunegrassCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addVppGrass(on root: SCNNode) {
        if root.childNode(withName: "htVppGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVppGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softPrairieJunegrassCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addVppButterfly(on root: SCNNode) {
        if root.childNode(withName: "htVppButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVppButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softPrairieJunegrassCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVppStone(on root: SCNNode) {
        if root.childNode(withName: "htVppStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVppStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softPrairieJunegrassCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVppSoil(on root: SCNNode) {
        if root.childNode(withName: "htVppSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVppSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPrairieJunegrassCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVppCloth(on root: SCNNode) {
        if root.childNode(withName: "htVppCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVppCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPrairieJunegrassCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVppBase(on root: SCNNode) {
        if root.childNode(withName: "htVppBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVppBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPrairieJunegrassCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVppShadow(on root: SCNNode) {
        if root.childNode(withName: "htVppShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVppShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPrairieJunegrassCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPrairieJunegrassCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
