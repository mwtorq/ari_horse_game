import SceneKit
import UIKit

/// Soft HT SoftMoistureMeterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMoistureMeterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDPEBlooms(on: root)
        addDPEStems(on: root)
        addDPELeaves(on: root)
        addDPEBees(on: root)
        addDPEDew(on: root)
        addDPEGrass(on: root)
        addDPEButterfly(on: root)
        addDPEStone(on: root)
        addDPESoil(on: root)
        addDPECloth(on: root)
        addDPEBase(on: root)
        addDPEShadow(on: root)
        polishSoftMoistureMeterMossCrestMaterials(on: root)
    }

    private static func addDPEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDPEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPEBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softMoistureMeterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDPEStems(on root: SCNNode) {
        if root.childNode(withName: "htDPEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPEStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softMoistureMeterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDPELeaves(on root: SCNNode) {
        if root.childNode(withName: "htDPELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPELeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softMoistureMeterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDPEBees(on root: SCNNode) {
        if root.childNode(withName: "htDPEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPEBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softMoistureMeterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDPEDew(on root: SCNNode) {
        if root.childNode(withName: "htDPEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPEDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softMoistureMeterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDPEGrass(on root: SCNNode) {
        if root.childNode(withName: "htDPEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPEGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softMoistureMeterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDPEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDPEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPEButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softMoistureMeterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDPEStone(on root: SCNNode) {
        if root.childNode(withName: "htDPEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPEStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softMoistureMeterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDPESoil(on root: SCNNode) {
        if root.childNode(withName: "htDPESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPESoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMoistureMeterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDPECloth(on root: SCNNode) {
        if root.childNode(withName: "htDPECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPECloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMoistureMeterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDPEBase(on root: SCNNode) {
        if root.childNode(withName: "htDPEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPEBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMoistureMeterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDPEShadow(on root: SCNNode) {
        if root.childNode(withName: "htDPEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPEShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMoistureMeterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMoistureMeterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
