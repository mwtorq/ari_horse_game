import SceneKit
import UIKit

/// Soft HT SoftStuffSackMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStuffSackMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPqjBlooms(on: root)
        addPqjStems(on: root)
        addPqjLeaves(on: root)
        addPqjBees(on: root)
        addPqjDew(on: root)
        addPqjGrass(on: root)
        addPqjButterfly(on: root)
        addPqjStone(on: root)
        addPqjSoil(on: root)
        addPqjCloth(on: root)
        addPqjBase(on: root)
        addPqjShadow(on: root)
        polishSoftStuffSackMossCrestMaterials(on: root)
    }

    private static func addPqjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPqjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqjBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softStuffSackMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPqjStems(on root: SCNNode) {
        if root.childNode(withName: "htPqjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqjStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softStuffSackMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPqjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPqjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqjLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softStuffSackMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPqjBees(on root: SCNNode) {
        if root.childNode(withName: "htPqjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqjBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softStuffSackMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPqjDew(on root: SCNNode) {
        if root.childNode(withName: "htPqjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqjDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softStuffSackMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPqjGrass(on root: SCNNode) {
        if root.childNode(withName: "htPqjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqjGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softStuffSackMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPqjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPqjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqjButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softStuffSackMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPqjStone(on root: SCNNode) {
        if root.childNode(withName: "htPqjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqjStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softStuffSackMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPqjSoil(on root: SCNNode) {
        if root.childNode(withName: "htPqjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqjSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStuffSackMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPqjCloth(on root: SCNNode) {
        if root.childNode(withName: "htPqjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqjCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStuffSackMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPqjBase(on root: SCNNode) {
        if root.childNode(withName: "htPqjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqjBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStuffSackMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPqjShadow(on root: SCNNode) {
        if root.childNode(withName: "htPqjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqjShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStuffSackMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStuffSackMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
