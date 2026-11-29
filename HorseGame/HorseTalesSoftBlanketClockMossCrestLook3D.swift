import SceneKit
import UIKit

/// Soft HT SoftBlanketClockMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlanketClockMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHRFBlooms(on: root)
        addHRFStems(on: root)
        addHRFLeaves(on: root)
        addHRFBees(on: root)
        addHRFDew(on: root)
        addHRFGrass(on: root)
        addHRFButterfly(on: root)
        addHRFStone(on: root)
        addHRFSoil(on: root)
        addHRFCloth(on: root)
        addHRFBase(on: root)
        addHRFShadow(on: root)
        polishSoftBlanketClockMossCrestMaterials(on: root)
    }

    private static func addHRFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHRFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRFBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlanketClockMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHRFStems(on root: SCNNode) {
        if root.childNode(withName: "htHRFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRFStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlanketClockMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHRFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHRFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRFLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlanketClockMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHRFBees(on root: SCNNode) {
        if root.childNode(withName: "htHRFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRFBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlanketClockMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHRFDew(on root: SCNNode) {
        if root.childNode(withName: "htHRFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRFDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlanketClockMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHRFGrass(on root: SCNNode) {
        if root.childNode(withName: "htHRFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRFGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlanketClockMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHRFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHRFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRFButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlanketClockMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHRFStone(on root: SCNNode) {
        if root.childNode(withName: "htHRFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRFStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlanketClockMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHRFSoil(on root: SCNNode) {
        if root.childNode(withName: "htHRFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRFSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBlanketClockMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHRFCloth(on root: SCNNode) {
        if root.childNode(withName: "htHRFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRFCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBlanketClockMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHRFBase(on root: SCNNode) {
        if root.childNode(withName: "htHRFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRFBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBlanketClockMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHRFShadow(on root: SCNNode) {
        if root.childNode(withName: "htHRFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRFShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBlanketClockMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlanketClockMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
