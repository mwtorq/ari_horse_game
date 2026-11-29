import SceneKit
import UIKit

/// Soft HT SoftBarnLaundryMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarnLaundryMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGPEBlooms(on: root)
        addGPEStems(on: root)
        addGPELeaves(on: root)
        addGPEBees(on: root)
        addGPEDew(on: root)
        addGPEGrass(on: root)
        addGPEButterfly(on: root)
        addGPEStone(on: root)
        addGPESoil(on: root)
        addGPECloth(on: root)
        addGPEBase(on: root)
        addGPEShadow(on: root)
        polishSoftBarnLaundryMossCrestMaterials(on: root)
    }

    private static func addGPEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGPEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPEBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarnLaundryMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPEStems(on root: SCNNode) {
        if root.childNode(withName: "htGPEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPEStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarnLaundryMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGPELeaves(on root: SCNNode) {
        if root.childNode(withName: "htGPELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPELeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarnLaundryMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGPEBees(on root: SCNNode) {
        if root.childNode(withName: "htGPEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPEBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarnLaundryMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPEDew(on root: SCNNode) {
        if root.childNode(withName: "htGPEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPEDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarnLaundryMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGPEGrass(on root: SCNNode) {
        if root.childNode(withName: "htGPEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPEGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarnLaundryMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGPEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGPEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPEButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarnLaundryMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPEStone(on root: SCNNode) {
        if root.childNode(withName: "htGPEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPEStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarnLaundryMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGPESoil(on root: SCNNode) {
        if root.childNode(withName: "htGPESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPESoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBarnLaundryMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPECloth(on root: SCNNode) {
        if root.childNode(withName: "htGPECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPECloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBarnLaundryMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPEBase(on root: SCNNode) {
        if root.childNode(withName: "htGPEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPEBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBarnLaundryMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPEShadow(on root: SCNNode) {
        if root.childNode(withName: "htGPEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPEShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBarnLaundryMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarnLaundryMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
