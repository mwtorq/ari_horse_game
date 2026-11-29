import SceneKit
import UIKit

/// Soft HT SoftTrackwayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrackwayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSeiBlooms(on: root)
        addSeiStems(on: root)
        addSeiLeaves(on: root)
        addSeiBees(on: root)
        addSeiDew(on: root)
        addSeiGrass(on: root)
        addSeiButterfly(on: root)
        addSeiStone(on: root)
        addSeiSoil(on: root)
        addSeiCloth(on: root)
        addSeiBase(on: root)
        addSeiShadow(on: root)
        polishSoftTrackwayMossCrestMaterials(on: root)
    }

    private static func addSeiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSeiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSeiBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrackwayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSeiStems(on root: SCNNode) {
        if root.childNode(withName: "htSeiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSeiStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrackwayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSeiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSeiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSeiLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrackwayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSeiBees(on root: SCNNode) {
        if root.childNode(withName: "htSeiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSeiBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrackwayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSeiDew(on root: SCNNode) {
        if root.childNode(withName: "htSeiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSeiDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrackwayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSeiGrass(on root: SCNNode) {
        if root.childNode(withName: "htSeiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSeiGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrackwayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSeiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSeiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSeiButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrackwayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSeiStone(on root: SCNNode) {
        if root.childNode(withName: "htSeiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSeiStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrackwayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSeiSoil(on root: SCNNode) {
        if root.childNode(withName: "htSeiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSeiSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTrackwayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSeiCloth(on root: SCNNode) {
        if root.childNode(withName: "htSeiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSeiCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTrackwayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSeiBase(on root: SCNNode) {
        if root.childNode(withName: "htSeiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSeiBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTrackwayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSeiShadow(on root: SCNNode) {
        if root.childNode(withName: "htSeiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSeiShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTrackwayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrackwayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
