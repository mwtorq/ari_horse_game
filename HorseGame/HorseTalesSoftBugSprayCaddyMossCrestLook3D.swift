import SceneKit
import UIKit

/// Soft HT SoftBugSprayCaddyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBugSprayCaddyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDTFBlooms(on: root)
        addDTFStems(on: root)
        addDTFLeaves(on: root)
        addDTFBees(on: root)
        addDTFDew(on: root)
        addDTFGrass(on: root)
        addDTFButterfly(on: root)
        addDTFStone(on: root)
        addDTFSoil(on: root)
        addDTFCloth(on: root)
        addDTFBase(on: root)
        addDTFShadow(on: root)
        polishSoftBugSprayCaddyMossCrestMaterials(on: root)
    }

    private static func addDTFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDTFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTFBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBugSprayCaddyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDTFStems(on root: SCNNode) {
        if root.childNode(withName: "htDTFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTFStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBugSprayCaddyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDTFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDTFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTFLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBugSprayCaddyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDTFBees(on root: SCNNode) {
        if root.childNode(withName: "htDTFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTFBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBugSprayCaddyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDTFDew(on root: SCNNode) {
        if root.childNode(withName: "htDTFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTFDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBugSprayCaddyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDTFGrass(on root: SCNNode) {
        if root.childNode(withName: "htDTFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTFGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBugSprayCaddyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDTFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDTFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTFButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBugSprayCaddyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDTFStone(on root: SCNNode) {
        if root.childNode(withName: "htDTFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTFStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBugSprayCaddyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDTFSoil(on root: SCNNode) {
        if root.childNode(withName: "htDTFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTFSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBugSprayCaddyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDTFCloth(on root: SCNNode) {
        if root.childNode(withName: "htDTFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTFCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBugSprayCaddyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDTFBase(on root: SCNNode) {
        if root.childNode(withName: "htDTFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTFBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBugSprayCaddyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDTFShadow(on root: SCNNode) {
        if root.childNode(withName: "htDTFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTFShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBugSprayCaddyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBugSprayCaddyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
