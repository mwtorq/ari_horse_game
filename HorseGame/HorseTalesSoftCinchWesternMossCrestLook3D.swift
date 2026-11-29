import SceneKit
import UIKit

/// Soft HT SoftCinchWesternMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCinchWesternMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFJOBlooms(on: root)
        addFJOStems(on: root)
        addFJOLeaves(on: root)
        addFJOBees(on: root)
        addFJODew(on: root)
        addFJOGrass(on: root)
        addFJOButterfly(on: root)
        addFJOStone(on: root)
        addFJOSoil(on: root)
        addFJOCloth(on: root)
        addFJOBase(on: root)
        addFJOShadow(on: root)
        polishSoftCinchWesternMossCrestMaterials(on: root)
    }

    private static func addFJOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFJOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJOBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCinchWesternMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFJOStems(on root: SCNNode) {
        if root.childNode(withName: "htFJOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJOStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCinchWesternMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFJOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFJOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJOLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCinchWesternMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFJOBees(on root: SCNNode) {
        if root.childNode(withName: "htFJOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJOBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCinchWesternMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFJODew(on root: SCNNode) {
        if root.childNode(withName: "htFJODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJODew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCinchWesternMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFJOGrass(on root: SCNNode) {
        if root.childNode(withName: "htFJOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJOGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCinchWesternMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFJOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFJOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJOButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCinchWesternMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFJOStone(on root: SCNNode) {
        if root.childNode(withName: "htFJOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJOStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCinchWesternMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFJOSoil(on root: SCNNode) {
        if root.childNode(withName: "htFJOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJOSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCinchWesternMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFJOCloth(on root: SCNNode) {
        if root.childNode(withName: "htFJOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJOCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCinchWesternMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFJOBase(on root: SCNNode) {
        if root.childNode(withName: "htFJOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJOBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCinchWesternMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFJOShadow(on root: SCNNode) {
        if root.childNode(withName: "htFJOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJOShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCinchWesternMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCinchWesternMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
