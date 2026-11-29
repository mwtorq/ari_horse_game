import SceneKit
import UIKit

/// Soft HT SoftCoastalMeadowCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoastalMeadowCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCmeBlooms(on: root)
        addCmeStems(on: root)
        addCmeLeaves(on: root)
        addCmeBees(on: root)
        addCmeDew(on: root)
        addCmeGrass(on: root)
        addCmeButterfly(on: root)
        addCmeStone(on: root)
        addCmeSoil(on: root)
        addCmeCloth(on: root)
        addCmeBase(on: root)
        addCmeShadow(on: root)
        polishSoftCoastalMeadowCrestMaterials(on: root)
    }

    private static func addCmeBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCmeBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmeBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoastalMeadowCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCmeStems(on root: SCNNode) {
        if root.childNode(withName: "htCmeStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmeStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoastalMeadowCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCmeLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCmeLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmeLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoastalMeadowCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCmeBees(on root: SCNNode) {
        if root.childNode(withName: "htCmeBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmeBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoastalMeadowCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCmeDew(on root: SCNNode) {
        if root.childNode(withName: "htCmeDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmeDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoastalMeadowCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCmeGrass(on root: SCNNode) {
        if root.childNode(withName: "htCmeGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmeGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoastalMeadowCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCmeButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCmeButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmeButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoastalMeadowCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCmeStone(on root: SCNNode) {
        if root.childNode(withName: "htCmeStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmeStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoastalMeadowCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCmeSoil(on root: SCNNode) {
        if root.childNode(withName: "htCmeSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmeSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCoastalMeadowCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCmeCloth(on root: SCNNode) {
        if root.childNode(withName: "htCmeCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmeCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCoastalMeadowCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCmeBase(on root: SCNNode) {
        if root.childNode(withName: "htCmeBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmeBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCoastalMeadowCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCmeShadow(on root: SCNNode) {
        if root.childNode(withName: "htCmeShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmeShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCoastalMeadowCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoastalMeadowCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
