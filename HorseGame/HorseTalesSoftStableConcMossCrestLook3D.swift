import SceneKit
import UIKit

/// Soft HT SoftStableConcMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStableConcMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGREBlooms(on: root)
        addGREStems(on: root)
        addGRELeaves(on: root)
        addGREBees(on: root)
        addGREDew(on: root)
        addGREGrass(on: root)
        addGREButterfly(on: root)
        addGREStone(on: root)
        addGRESoil(on: root)
        addGRECloth(on: root)
        addGREBase(on: root)
        addGREShadow(on: root)
        polishSoftStableConcMossCrestMaterials(on: root)
    }

    private static func addGREBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGREBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGREBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softStableConcMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGREStems(on root: SCNNode) {
        if root.childNode(withName: "htGREStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGREStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softStableConcMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGRELeaves(on root: SCNNode) {
        if root.childNode(withName: "htGRELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRELeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softStableConcMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGREBees(on root: SCNNode) {
        if root.childNode(withName: "htGREBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGREBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softStableConcMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGREDew(on root: SCNNode) {
        if root.childNode(withName: "htGREDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGREDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softStableConcMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGREGrass(on root: SCNNode) {
        if root.childNode(withName: "htGREGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGREGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softStableConcMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGREButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGREButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGREButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softStableConcMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGREStone(on root: SCNNode) {
        if root.childNode(withName: "htGREStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGREStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softStableConcMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGRESoil(on root: SCNNode) {
        if root.childNode(withName: "htGRESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRESoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStableConcMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGRECloth(on root: SCNNode) {
        if root.childNode(withName: "htGRECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRECloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStableConcMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGREBase(on root: SCNNode) {
        if root.childNode(withName: "htGREBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGREBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStableConcMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGREShadow(on root: SCNNode) {
        if root.childNode(withName: "htGREShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGREShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStableConcMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStableConcMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
