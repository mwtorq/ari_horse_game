import SceneKit
import UIKit

/// Soft HT SoftPinPunchSetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPinPunchSetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDBEBlooms(on: root)
        addDBEStems(on: root)
        addDBELeaves(on: root)
        addDBEBees(on: root)
        addDBEDew(on: root)
        addDBEGrass(on: root)
        addDBEButterfly(on: root)
        addDBEStone(on: root)
        addDBESoil(on: root)
        addDBECloth(on: root)
        addDBEBase(on: root)
        addDBEShadow(on: root)
        polishSoftPinPunchSetMossCrestMaterials(on: root)
    }

    private static func addDBEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDBEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBEBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softPinPunchSetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBEStems(on root: SCNNode) {
        if root.childNode(withName: "htDBEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBEStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softPinPunchSetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDBELeaves(on root: SCNNode) {
        if root.childNode(withName: "htDBELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBELeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softPinPunchSetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDBEBees(on root: SCNNode) {
        if root.childNode(withName: "htDBEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBEBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softPinPunchSetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBEDew(on root: SCNNode) {
        if root.childNode(withName: "htDBEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBEDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softPinPunchSetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDBEGrass(on root: SCNNode) {
        if root.childNode(withName: "htDBEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBEGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softPinPunchSetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDBEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDBEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBEButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softPinPunchSetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBEStone(on root: SCNNode) {
        if root.childNode(withName: "htDBEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBEStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softPinPunchSetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDBESoil(on root: SCNNode) {
        if root.childNode(withName: "htDBESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBESoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPinPunchSetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBECloth(on root: SCNNode) {
        if root.childNode(withName: "htDBECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBECloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPinPunchSetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBEBase(on root: SCNNode) {
        if root.childNode(withName: "htDBEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBEBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPinPunchSetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBEShadow(on root: SCNNode) {
        if root.childNode(withName: "htDBEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBEShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPinPunchSetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPinPunchSetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
