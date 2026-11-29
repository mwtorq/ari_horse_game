import SceneKit
import UIKit

/// Soft HT SoftEmergencyKitShowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEmergencyKitShowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFUABlooms(on: root)
        addFUAStems(on: root)
        addFUALeaves(on: root)
        addFUABees(on: root)
        addFUADew(on: root)
        addFUAGrass(on: root)
        addFUAButterfly(on: root)
        addFUAStone(on: root)
        addFUASoil(on: root)
        addFUACloth(on: root)
        addFUABase(on: root)
        addFUAShadow(on: root)
        polishSoftEmergencyKitShowMossCrestMaterials(on: root)
    }

    private static func addFUABlooms(on root: SCNNode) {
        if root.childNode(withName: "htFUABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUABlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softEmergencyKitShowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFUAStems(on root: SCNNode) {
        if root.childNode(withName: "htFUAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUAStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softEmergencyKitShowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFUALeaves(on root: SCNNode) {
        if root.childNode(withName: "htFUALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUALeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softEmergencyKitShowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFUABees(on root: SCNNode) {
        if root.childNode(withName: "htFUABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUABees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softEmergencyKitShowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFUADew(on root: SCNNode) {
        if root.childNode(withName: "htFUADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUADew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softEmergencyKitShowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFUAGrass(on root: SCNNode) {
        if root.childNode(withName: "htFUAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUAGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softEmergencyKitShowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFUAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFUAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUAButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softEmergencyKitShowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFUAStone(on root: SCNNode) {
        if root.childNode(withName: "htFUAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUAStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softEmergencyKitShowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFUASoil(on root: SCNNode) {
        if root.childNode(withName: "htFUASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUASoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softEmergencyKitShowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFUACloth(on root: SCNNode) {
        if root.childNode(withName: "htFUACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUACloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softEmergencyKitShowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFUABase(on root: SCNNode) {
        if root.childNode(withName: "htFUABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUABase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softEmergencyKitShowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFUAShadow(on root: SCNNode) {
        if root.childNode(withName: "htFUAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUAShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softEmergencyKitShowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEmergencyKitShowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
