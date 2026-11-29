import SceneKit
import UIKit

/// Soft HT SoftHairNetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHairNetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBERBlooms(on: root)
        addBERStems(on: root)
        addBERLeaves(on: root)
        addBERBees(on: root)
        addBERDew(on: root)
        addBERGrass(on: root)
        addBERButterfly(on: root)
        addBERStone(on: root)
        addBERSoil(on: root)
        addBERCloth(on: root)
        addBERBase(on: root)
        addBERShadow(on: root)
        polishSoftHairNetMossCrestMaterials(on: root)
    }

    private static func addBERBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBERBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBERBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softHairNetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBERStems(on root: SCNNode) {
        if root.childNode(withName: "htBERStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBERStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softHairNetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBERLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBERLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBERLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softHairNetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBERBees(on root: SCNNode) {
        if root.childNode(withName: "htBERBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBERBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softHairNetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBERDew(on root: SCNNode) {
        if root.childNode(withName: "htBERDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBERDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softHairNetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBERGrass(on root: SCNNode) {
        if root.childNode(withName: "htBERGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBERGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softHairNetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBERButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBERButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBERButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softHairNetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBERStone(on root: SCNNode) {
        if root.childNode(withName: "htBERStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBERStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softHairNetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBERSoil(on root: SCNNode) {
        if root.childNode(withName: "htBERSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBERSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHairNetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBERCloth(on root: SCNNode) {
        if root.childNode(withName: "htBERCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBERCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHairNetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBERBase(on root: SCNNode) {
        if root.childNode(withName: "htBERBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBERBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHairNetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBERShadow(on root: SCNNode) {
        if root.childNode(withName: "htBERShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBERShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHairNetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHairNetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
