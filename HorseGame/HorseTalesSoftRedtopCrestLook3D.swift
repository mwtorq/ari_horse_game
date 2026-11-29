import SceneKit
import UIKit

/// Soft HT SoftRedtopCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRedtopCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRtpBlooms(on: root)
        addRtpStems(on: root)
        addRtpLeaves(on: root)
        addRtpBees(on: root)
        addRtpDew(on: root)
        addRtpGrass(on: root)
        addRtpButterfly(on: root)
        addRtpStone(on: root)
        addRtpSoil(on: root)
        addRtpCloth(on: root)
        addRtpBase(on: root)
        addRtpShadow(on: root)
        polishSoftRedtopCrestMaterials(on: root)
    }

    private static func addRtpBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRtpBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRtpBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softRedtopCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRtpStems(on root: SCNNode) {
        if root.childNode(withName: "htRtpStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRtpStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softRedtopCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRtpLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRtpLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRtpLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softRedtopCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRtpBees(on root: SCNNode) {
        if root.childNode(withName: "htRtpBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRtpBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softRedtopCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRtpDew(on root: SCNNode) {
        if root.childNode(withName: "htRtpDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRtpDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softRedtopCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRtpGrass(on root: SCNNode) {
        if root.childNode(withName: "htRtpGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRtpGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softRedtopCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRtpButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRtpButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRtpButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softRedtopCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRtpStone(on root: SCNNode) {
        if root.childNode(withName: "htRtpStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRtpStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softRedtopCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRtpSoil(on root: SCNNode) {
        if root.childNode(withName: "htRtpSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRtpSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRedtopCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRtpCloth(on root: SCNNode) {
        if root.childNode(withName: "htRtpCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRtpCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRedtopCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRtpBase(on root: SCNNode) {
        if root.childNode(withName: "htRtpBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRtpBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRedtopCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRtpShadow(on root: SCNNode) {
        if root.childNode(withName: "htRtpShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRtpShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRedtopCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRedtopCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
