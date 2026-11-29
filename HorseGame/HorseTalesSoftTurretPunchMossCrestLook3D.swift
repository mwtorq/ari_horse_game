import SceneKit
import UIKit

/// Soft HT SoftTurretPunchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTurretPunchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEWABlooms(on: root)
        addEWAStems(on: root)
        addEWALeaves(on: root)
        addEWABees(on: root)
        addEWADew(on: root)
        addEWAGrass(on: root)
        addEWAButterfly(on: root)
        addEWAStone(on: root)
        addEWASoil(on: root)
        addEWACloth(on: root)
        addEWABase(on: root)
        addEWAShadow(on: root)
        polishSoftTurretPunchMossCrestMaterials(on: root)
    }

    private static func addEWABlooms(on root: SCNNode) {
        if root.childNode(withName: "htEWABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWABlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softTurretPunchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWAStems(on root: SCNNode) {
        if root.childNode(withName: "htEWAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWAStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softTurretPunchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEWALeaves(on root: SCNNode) {
        if root.childNode(withName: "htEWALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWALeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softTurretPunchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEWABees(on root: SCNNode) {
        if root.childNode(withName: "htEWABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWABees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softTurretPunchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWADew(on root: SCNNode) {
        if root.childNode(withName: "htEWADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWADew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softTurretPunchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEWAGrass(on root: SCNNode) {
        if root.childNode(withName: "htEWAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWAGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softTurretPunchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEWAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEWAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWAButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softTurretPunchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWAStone(on root: SCNNode) {
        if root.childNode(withName: "htEWAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWAStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softTurretPunchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEWASoil(on root: SCNNode) {
        if root.childNode(withName: "htEWASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWASoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTurretPunchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWACloth(on root: SCNNode) {
        if root.childNode(withName: "htEWACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWACloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTurretPunchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWABase(on root: SCNNode) {
        if root.childNode(withName: "htEWABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWABase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTurretPunchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWAShadow(on root: SCNNode) {
        if root.childNode(withName: "htEWAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWAShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTurretPunchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTurretPunchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
