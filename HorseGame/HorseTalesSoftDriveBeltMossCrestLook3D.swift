import SceneKit
import UIKit

/// Soft HT SoftDriveBeltMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDriveBeltMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCCCBlooms(on: root)
        addCCCStems(on: root)
        addCCCLeaves(on: root)
        addCCCBees(on: root)
        addCCCDew(on: root)
        addCCCGrass(on: root)
        addCCCButterfly(on: root)
        addCCCStone(on: root)
        addCCCSoil(on: root)
        addCCCCloth(on: root)
        addCCCBase(on: root)
        addCCCShadow(on: root)
        polishSoftDriveBeltMossCrestMaterials(on: root)
    }

    private static func addCCCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCCCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCCBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softDriveBeltMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCCCStems(on root: SCNNode) {
        if root.childNode(withName: "htCCCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCCStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softDriveBeltMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCCCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCCCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCCLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softDriveBeltMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCCCBees(on root: SCNNode) {
        if root.childNode(withName: "htCCCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCCBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softDriveBeltMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCCCDew(on root: SCNNode) {
        if root.childNode(withName: "htCCCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCCDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softDriveBeltMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCCCGrass(on root: SCNNode) {
        if root.childNode(withName: "htCCCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCCGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softDriveBeltMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCCCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCCCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCCButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softDriveBeltMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCCCStone(on root: SCNNode) {
        if root.childNode(withName: "htCCCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCCStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softDriveBeltMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCCCSoil(on root: SCNNode) {
        if root.childNode(withName: "htCCCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCCSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDriveBeltMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCCCCloth(on root: SCNNode) {
        if root.childNode(withName: "htCCCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCCCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDriveBeltMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCCCBase(on root: SCNNode) {
        if root.childNode(withName: "htCCCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCCBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDriveBeltMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCCCShadow(on root: SCNNode) {
        if root.childNode(withName: "htCCCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCCShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDriveBeltMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDriveBeltMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
