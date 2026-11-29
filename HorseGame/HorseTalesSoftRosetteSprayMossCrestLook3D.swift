import SceneKit
import UIKit

/// Soft HT SoftRosetteSprayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRosetteSprayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIRSBlooms(on: root)
        addIRSStems(on: root)
        addIRSLeaves(on: root)
        addIRSBees(on: root)
        addIRSDew(on: root)
        addIRSGrass(on: root)
        addIRSButterfly(on: root)
        addIRSStone(on: root)
        addIRSSoil(on: root)
        addIRSCloth(on: root)
        addIRSBase(on: root)
        addIRSShadow(on: root)
        polishSoftRosetteSprayMossCrestMaterials(on: root)
    }

    private static func addIRSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIRSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRSBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softRosetteSprayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIRSStems(on root: SCNNode) {
        if root.childNode(withName: "htIRSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRSStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softRosetteSprayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIRSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIRSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRSLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softRosetteSprayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIRSBees(on root: SCNNode) {
        if root.childNode(withName: "htIRSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRSBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softRosetteSprayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIRSDew(on root: SCNNode) {
        if root.childNode(withName: "htIRSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRSDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softRosetteSprayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIRSGrass(on root: SCNNode) {
        if root.childNode(withName: "htIRSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRSGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softRosetteSprayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIRSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIRSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRSButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softRosetteSprayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIRSStone(on root: SCNNode) {
        if root.childNode(withName: "htIRSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRSStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softRosetteSprayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIRSSoil(on root: SCNNode) {
        if root.childNode(withName: "htIRSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRSSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRosetteSprayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIRSCloth(on root: SCNNode) {
        if root.childNode(withName: "htIRSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRSCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRosetteSprayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIRSBase(on root: SCNNode) {
        if root.childNode(withName: "htIRSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRSBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRosetteSprayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIRSShadow(on root: SCNNode) {
        if root.childNode(withName: "htIRSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRSShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRosetteSprayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRosetteSprayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
