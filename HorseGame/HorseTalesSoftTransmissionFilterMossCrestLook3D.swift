import SceneKit
import UIKit

/// Soft HT SoftTransmissionFilterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTransmissionFilterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCRABlooms(on: root)
        addCRAStems(on: root)
        addCRALeaves(on: root)
        addCRABees(on: root)
        addCRADew(on: root)
        addCRAGrass(on: root)
        addCRAButterfly(on: root)
        addCRAStone(on: root)
        addCRASoil(on: root)
        addCRACloth(on: root)
        addCRABase(on: root)
        addCRAShadow(on: root)
        polishSoftTransmissionFilterMossCrestMaterials(on: root)
    }

    private static func addCRABlooms(on root: SCNNode) {
        if root.childNode(withName: "htCRABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRABlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softTransmissionFilterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCRAStems(on root: SCNNode) {
        if root.childNode(withName: "htCRAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRAStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softTransmissionFilterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCRALeaves(on root: SCNNode) {
        if root.childNode(withName: "htCRALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRALeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softTransmissionFilterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCRABees(on root: SCNNode) {
        if root.childNode(withName: "htCRABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRABees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softTransmissionFilterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCRADew(on root: SCNNode) {
        if root.childNode(withName: "htCRADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRADew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softTransmissionFilterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCRAGrass(on root: SCNNode) {
        if root.childNode(withName: "htCRAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRAGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softTransmissionFilterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCRAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCRAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRAButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softTransmissionFilterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCRAStone(on root: SCNNode) {
        if root.childNode(withName: "htCRAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRAStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softTransmissionFilterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCRASoil(on root: SCNNode) {
        if root.childNode(withName: "htCRASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRASoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTransmissionFilterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCRACloth(on root: SCNNode) {
        if root.childNode(withName: "htCRACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRACloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTransmissionFilterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCRABase(on root: SCNNode) {
        if root.childNode(withName: "htCRABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRABase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTransmissionFilterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCRAShadow(on root: SCNNode) {
        if root.childNode(withName: "htCRAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRAShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTransmissionFilterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTransmissionFilterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
