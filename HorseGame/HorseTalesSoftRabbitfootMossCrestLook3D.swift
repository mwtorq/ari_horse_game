import SceneKit
import UIKit

/// Soft HT SoftRabbitfootMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRabbitfootMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAAOBlooms(on: root)
        addAAOStems(on: root)
        addAAOLeaves(on: root)
        addAAOBees(on: root)
        addAAODew(on: root)
        addAAOGrass(on: root)
        addAAOButterfly(on: root)
        addAAOStone(on: root)
        addAAOSoil(on: root)
        addAAOCloth(on: root)
        addAAOBase(on: root)
        addAAOShadow(on: root)
        polishSoftRabbitfootMossCrestMaterials(on: root)
    }

    private static func addAAOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAAOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAOBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softRabbitfootMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAAOStems(on root: SCNNode) {
        if root.childNode(withName: "htAAOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAOStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softRabbitfootMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAAOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAAOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAOLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softRabbitfootMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAAOBees(on root: SCNNode) {
        if root.childNode(withName: "htAAOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAOBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softRabbitfootMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAAODew(on root: SCNNode) {
        if root.childNode(withName: "htAAODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAODew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softRabbitfootMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAAOGrass(on root: SCNNode) {
        if root.childNode(withName: "htAAOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAOGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softRabbitfootMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAAOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAAOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAOButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softRabbitfootMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAAOStone(on root: SCNNode) {
        if root.childNode(withName: "htAAOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAOStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softRabbitfootMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAAOSoil(on root: SCNNode) {
        if root.childNode(withName: "htAAOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAOSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRabbitfootMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAAOCloth(on root: SCNNode) {
        if root.childNode(withName: "htAAOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAOCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRabbitfootMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAAOBase(on root: SCNNode) {
        if root.childNode(withName: "htAAOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAOBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRabbitfootMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAAOShadow(on root: SCNNode) {
        if root.childNode(withName: "htAAOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAOShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRabbitfootMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRabbitfootMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
