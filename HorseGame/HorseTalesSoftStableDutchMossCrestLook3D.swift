import SceneKit
import UIKit

/// Soft HT SoftStableDutchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStableDutchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGQUBlooms(on: root)
        addGQUStems(on: root)
        addGQULeaves(on: root)
        addGQUBees(on: root)
        addGQUDew(on: root)
        addGQUGrass(on: root)
        addGQUButterfly(on: root)
        addGQUStone(on: root)
        addGQUSoil(on: root)
        addGQUCloth(on: root)
        addGQUBase(on: root)
        addGQUShadow(on: root)
        polishSoftStableDutchMossCrestMaterials(on: root)
    }

    private static func addGQUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGQUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQUBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softStableDutchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGQUStems(on root: SCNNode) {
        if root.childNode(withName: "htGQUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQUStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softStableDutchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGQULeaves(on root: SCNNode) {
        if root.childNode(withName: "htGQULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQULeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softStableDutchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGQUBees(on root: SCNNode) {
        if root.childNode(withName: "htGQUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQUBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softStableDutchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGQUDew(on root: SCNNode) {
        if root.childNode(withName: "htGQUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQUDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softStableDutchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGQUGrass(on root: SCNNode) {
        if root.childNode(withName: "htGQUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQUGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softStableDutchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGQUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGQUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQUButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softStableDutchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGQUStone(on root: SCNNode) {
        if root.childNode(withName: "htGQUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQUStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softStableDutchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGQUSoil(on root: SCNNode) {
        if root.childNode(withName: "htGQUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQUSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStableDutchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGQUCloth(on root: SCNNode) {
        if root.childNode(withName: "htGQUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQUCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStableDutchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGQUBase(on root: SCNNode) {
        if root.childNode(withName: "htGQUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQUBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStableDutchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGQUShadow(on root: SCNNode) {
        if root.childNode(withName: "htGQUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQUShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStableDutchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStableDutchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
