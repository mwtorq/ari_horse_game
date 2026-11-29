import SceneKit
import UIKit

/// Soft HT SoftGroningenTumblerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGroningenTumblerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBSFBlooms(on: root)
        addBSFStems(on: root)
        addBSFLeaves(on: root)
        addBSFBees(on: root)
        addBSFDew(on: root)
        addBSFGrass(on: root)
        addBSFButterfly(on: root)
        addBSFStone(on: root)
        addBSFSoil(on: root)
        addBSFCloth(on: root)
        addBSFBase(on: root)
        addBSFShadow(on: root)
        polishSoftGroningenTumblerMossCrestMaterials(on: root)
    }

    private static func addBSFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBSFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSFBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softGroningenTumblerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBSFStems(on root: SCNNode) {
        if root.childNode(withName: "htBSFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSFStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softGroningenTumblerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBSFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBSFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSFLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softGroningenTumblerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBSFBees(on root: SCNNode) {
        if root.childNode(withName: "htBSFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSFBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softGroningenTumblerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBSFDew(on root: SCNNode) {
        if root.childNode(withName: "htBSFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSFDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softGroningenTumblerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBSFGrass(on root: SCNNode) {
        if root.childNode(withName: "htBSFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSFGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softGroningenTumblerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBSFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBSFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSFButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softGroningenTumblerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBSFStone(on root: SCNNode) {
        if root.childNode(withName: "htBSFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSFStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softGroningenTumblerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBSFSoil(on root: SCNNode) {
        if root.childNode(withName: "htBSFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSFSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGroningenTumblerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBSFCloth(on root: SCNNode) {
        if root.childNode(withName: "htBSFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSFCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGroningenTumblerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBSFBase(on root: SCNNode) {
        if root.childNode(withName: "htBSFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSFBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGroningenTumblerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBSFShadow(on root: SCNNode) {
        if root.childNode(withName: "htBSFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSFShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGroningenTumblerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGroningenTumblerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
