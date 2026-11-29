import SceneKit
import UIKit

/// Soft HT stallnameplate accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesStallNamePlateLook3D {

    static func applyAll(on root: SCNNode) {
        addPlate(on: root)
        addBrackets(on: root)
        addStars(on: root)
        addRibbons(on: root)
        addPeg(on: root)
        addHalter(on: root)
        addNumber(on: root)
        addWreath(on: root)
        addShelf(on: root)
        addTrophy(on: root)
        addFrame(on: root)
        addShadow(on: root)
        polishStallNamePlateMaterials(on: root)
    

    }
    private static func addPlate(on root: SCNNode) {
        if root.childNode(withName: "htStallPlate", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htStallPlate"
        let p = WorldCoords3D.place(.barn)
        let pl = GeometryKit3D.stallNamePlateBoard()
        pl.position = SCNVector3(p.x + 0.5, 1.6, p.z + 1.8)
        group.addChildNode(pl)
        root.addChildNode(group)
    

    }
    private static func addBrackets(on root: SCNNode) {
        if root.childNode(withName: "htStallBrackets", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htStallBrackets"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.stallNamePlateBracket(index: i)
            b.position = SCNVector3(p.x + 0.5 + (i == 0 ? -0.3 : 0.3), 1.6, p.z + 1.75)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    

    }
    private static func addStars(on root: SCNNode) {
        if root.childNode(withName: "htStallStars", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htStallStars"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let s = GeometryKit3D.stallNameStar(index: i)
            s.position = SCNVector3(p.x + 0.3 + Float(i) * 0.15, 1.75, p.z + 1.85)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    

    }
    private static func addRibbons(on root: SCNNode) {
        if root.childNode(withName: "htStallRibbons", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htStallRibbons"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let r = GeometryKit3D.stallRibbon(index: i)
            r.position = SCNVector3(p.x + 0.9, 1.4 - Float(i) * 0.05, p.z + 1.85)
            group.addChildNode(r)
        }
        root.addChildNode(group)
    

    }
    private static func addPeg(on root: SCNNode) {
        if root.childNode(withName: "htStallPeg", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htStallPeg"
        let p = WorldCoords3D.place(.barn)
        let peg = GeometryKit3D.stallHookPeg()
        peg.position = SCNVector3(p.x + 0.5, 1.3, p.z + 1.85)
        group.addChildNode(peg)
        root.addChildNode(group)
    

    }
    private static func addHalter(on root: SCNNode) {
        if root.childNode(withName: "htStallHalter", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htStallHalter"
        let p = WorldCoords3D.place(.barn)
        let h = GeometryKit3D.stallHalterHang()
        h.position = SCNVector3(p.x + 0.5, 1.2, p.z + 1.9)
        group.addChildNode(h)
        root.addChildNode(group)
    

    }
    private static func addNumber(on root: SCNNode) {
        if root.childNode(withName: "htStallNumber", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htStallNumber"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.stallDoorNumber()
        n.position = SCNVector3(p.x + 0.1, 1.6, p.z + 1.85)
        group.addChildNode(n)
        root.addChildNode(group)
    

    }
    private static func addWreath(on root: SCNNode) {
        if root.childNode(withName: "htStallWreath", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htStallWreath"
        let p = WorldCoords3D.place(.barn)
        let w = GeometryKit3D.stallWreathMini()
        w.position = SCNVector3(p.x + 0.9, 1.7, p.z + 1.85)
        group.addChildNode(w)
        root.addChildNode(group)
    

    }
    private static func addShelf(on root: SCNNode) {
        if root.childNode(withName: "htStallShelf", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htStallShelf"
        let p = WorldCoords3D.place(.barn)
        let s = GeometryKit3D.stallNameShelf()
        s.position = SCNVector3(p.x + 0.5, 1.4, p.z + 1.7)
        group.addChildNode(s)
        root.addChildNode(group)
    

    }
    private static func addTrophy(on root: SCNNode) {
        if root.childNode(withName: "htStallTrophy", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htStallTrophy"
        let p = WorldCoords3D.place(.barn)
        let t = GeometryKit3D.stallTrophyMini()
        t.position = SCNVector3(p.x + 0.5, 1.42, p.z + 1.7)
        group.addChildNode(t)
        root.addChildNode(group)
    

    }
    private static func addFrame(on root: SCNNode) {
        if root.childNode(withName: "htStallFrame", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htStallFrame"
        let p = WorldCoords3D.place(.barn)
        let f = GeometryKit3D.stallPhotoFrame()
        f.position = SCNVector3(p.x + 0.15, 1.45, p.z + 1.7)
        group.addChildNode(f)
        root.addChildNode(group)
    

    }
    private static func addShadow(on root: SCNNode) {
        if root.childNode(withName: "htStallShadow", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htStallShadow"
        let p = WorldCoords3D.place(.barn)
        let s = GeometryKit3D.stallNameShadow()
        s.position = SCNVector3(p.x + 0.5, 0.01, p.z + 1.8)
        group.addChildNode(s)
        root.addChildNode(group)
    

    }
    private static func polishStallNamePlateMaterials(on root: SCNNode) {
        let names: Set<String> = [
            "htStallPlate",
            "htStallBrackets",
            "htStallStars",
            "htStallRibbons",
            "htStallPeg",
            "htStallHalter",
            "htStallNumber",
            "htStallWreath",
            "htStallShelf",
            "htStallTrophy",
            "htStallFrame",
            "htStallShadow",
        ]
        root.enumerateChildNodes { node, _ in
            guard let n = node.name, names.contains(n) || n.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            if let m = node.geometry?.firstMaterial {
                m.roughness.contents = NSNumber(value: max((m.roughness.contents as? NSNumber)?.doubleValue ?? 0.75, 0.55))
            }
        }
    }
}
